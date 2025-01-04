From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wezterm: unbundle vendored libraries
Date: Sat, 04 Jan 2025 08:45:37 +0000
Message-ID: <370353.c2570796847@nixpkgs.nixlore.dev>
In-Reply-To: <370353@nixpkgs.nixlore.dev>
References: <370353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370353#issuecomment-2570796847
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes. Upstream seems to have bumped their bundling: https://github.com/wez/wezterm/commit/0eaf755d2503000d8ae7e80c0bf973dc298740db we should just switch to unstable in this case. They even switched away from the fork.
