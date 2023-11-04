From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: drop myself from packages that I don't activily maintain
Date: Sat, 04 Nov 2023 09:50:32 +0000
Message-ID: <265422.rc1382365398@nixpkgs.nixlore.dev>
In-Reply-To: <265422.patch.e1967eb6ccbf@nixpkgs.nixlore.dev>
References: <265422@nixpkgs.nixlore.dev> <265422.patch.e1967eb6ccbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265422#discussion_r1382365398
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -773,6 +773,6 @@ stdenv.mkDerivation (finalAttrs: {
>      # https://github.com/systemd/systemd/issues/20600#issuecomment-912338965
>      broken = stdenv.hostPlatform.isStatic;
>      priority = 10;
> -    maintainers = with maintainers; [ flokli kloenk mic92 ];

Probably I will still do some upstream work in a once in a while, but I am getting more pings from maintainer team than I can handle w.r.t. to my other projects.
