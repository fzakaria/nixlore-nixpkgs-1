From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatpak: support cross compilation
Date: Fri, 16 Aug 2024 22:21:42 +0000
Message-ID: <334324.c2294387514@nixpkgs.nixlore.dev>
In-Reply-To: <334324@nixpkgs.nixlore.dev>
References: <334324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334324#issuecomment-2294387514
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixed the nixfmt CI check, all lights green :)

btw if GH complains about nixfmt, the fix is `nix run '.#nixfmt-rfc-style' -- pkgs/by-name/fl/flatpak/package.nix`. i wish it would show that in the log instead of just `Error: `
