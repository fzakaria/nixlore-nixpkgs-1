From: "DaniD3v" <DaniD3v@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] sddm.theme => sddm.themePackage
Date: Sat, 14 Nov 2026 21:44:48 +0000
Message-ID: <412905.c6884666395@nixpkgs.nixlore.dev>
In-Reply-To: <412905@nixpkgs.nixlore.dev>
References: <412905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412905#issuecomment-6884666395
X-GitHub-Login: DaniD3v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a difference in closure size, e.g. for sddm + sddm-astronaut theme? I spent some time to reduce it and ensure only .out deps propagate

yes (just 7kb but still), I re-added the `.out` to make sure it takes the same dependencies
