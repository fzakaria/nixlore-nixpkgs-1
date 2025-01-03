From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wezterm: unbundle vendored libraries
Date: Fri, 03 Jan 2025 15:51:46 +0000
Message-ID: <370353.c2569449963@nixpkgs.nixlore.dev>
In-Reply-To: <370353@nixpkgs.nixlore.dev>
References: <370353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370353#issuecomment-2569449963
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We are not going to set knownVulnerabilities as long as hydra is not building the package! Wezterm takes ages to compile (30+ minutes on my laptop) and that will make the experience miserable for everyone! If we would just build vulnerable packages I would not care that much but that idea was heavily desputes for reasons I totally do not agree with.

IMO I have my doubts that those CVEs are actually exploitable in wezterm. I need to double check for what zlib is used but the font rendering libraries are only parsing fonts set by the user and not untrusted user input, so the risk is acceptable IMO.
