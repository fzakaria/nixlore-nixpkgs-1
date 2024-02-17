From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scrounge-ntfs: init at 0.9
Date: Sat, 17 Feb 2024 10:56:11 +0000
Message-ID: <288039.rc1493306160@nixpkgs.nixlore.dev>
In-Reply-To: <288039.rc1493304904@nixpkgs.nixlore.dev>
References: <288039@nixpkgs.nixlore.dev> <288039.rc1493304904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288039#discussion_r1493306160
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scrounge-ntfs/package.nix b/pkgs/by-name/sc/scrounge-ntfs/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Data recovery program for NTFS file systems";
> +    mainProgram = "scrounge-ntfs";
> +    homepage = "http://thewalter.net/stef/software/scrounge/";
> +    maintainers = with maintainers; [ d3vil0p3r ];
> +    platforms = platforms.unix;
> +    license = licenses.unfree;

Mmh actually also the [BlackArch PKGBUILD](https://github.com/BlackArch/blackarch/blob/master/packages/scrounge-ntfs/PKGBUILD) sets the license as BSD.
