From: "IncredibleLaser" <IncredibleLaser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nerd_fonts.symbols_only: Font is not installed
Date: Fri, 09 May 2025 16:08:57 +0000
Message-ID: <405476.c2867110948@nixpkgs.nixlore.dev>
In-Reply-To: <405476@nixpkgs.nixlore.dev>
References: <405476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405476#issuecomment-2867110948
X-GitHub-Login: IncredibleLaser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You probably have noto fonts available because it's pulled in via Plasma 6: https://github.com/NixOS/nixpkgs/blob/1d3aeb5a193b9ff13f63f4d9cc169fb88129f860/nixos/modules/services/desktop-managers/plasma6.nix#L244-L247 (set to noto-fonts by default in https://github.com/NixOS/nixpkgs/blob/1d3aeb5a193b9ff13f63f4d9cc169fb88129f860/nixos/modules/services/desktop-managers/plasma6.nix#L41-L44), not because it's in your `environment.systemPackages`.

Also nerd-fonts was renamed quite a bit ago, I posted about that when it hit unstable-small: https://feddit.org/post/5123083
