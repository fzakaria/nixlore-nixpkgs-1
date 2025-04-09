From: "Conni2461" <Conni2461@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diffutils: 3.11 -> 3.12
Date: Wed, 09 Apr 2025 13:17:32 +0000
Message-ID: <397374.rc2035352779@nixpkgs.nixlore.dev>
In-Reply-To: <397374.patch.1cced96c8d71@nixpkgs.nixlore.dev>
References: <397374@nixpkgs.nixlore.dev> <397374.patch.1cced96c8d71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397374#discussion_r2035352779
X-GitHub-Login: Conni2461
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/diffutils/default.nix b/pkgs/tools/text/diffutils/default.nix
> @@ -60,6 +60,6 @@ stdenv.mkDerivation rec {
>      description = "Commands for showing the differences between files (diff, cmp, etc.)";
>      license = licenses.gpl3;
>      platforms = platforms.unix;
> -    maintainers = with maintainers; [ das_j ];

changing this to helsinki-systems also includes das_j
