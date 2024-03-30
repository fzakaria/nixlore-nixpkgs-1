From: "Atry" <Atry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xz-5.6.x is trojaned (CVE-2024-3094)
Date: Sat, 30 Mar 2024 20:29:50 +0000
Message-ID: <300055.c2028462336@nixpkgs.nixlore.dev>
In-Reply-To: <300055@nixpkgs.nixlore.dev>
References: <300055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300055#issuecomment-2028462336
X-GitHub-Login: Atry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unlike other Linux distribution, where stable releases are preferred, `nixos-unstable` is widely used by Nix community, especially flakes.
I think it is worth to announce this CVE and recommend any projects depending on nixpkgs between https://github.com/NixOS/nixpkgs/pull/291205 and https://github.com/NixOS/nixpkgs/pull/300028 to switch to a different nixpkgs revision.
