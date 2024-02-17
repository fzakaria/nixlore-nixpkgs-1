From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scrounge-ntfs: init at 0.9
Date: Sat, 17 Feb 2024 11:23:51 +0000
Message-ID: <288039.rc1493314271@nixpkgs.nixlore.dev>
In-Reply-To: <288039.rc1493304904@nixpkgs.nixlore.dev>
References: <288039@nixpkgs.nixlore.dev> <288039.rc1493304904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288039#discussion_r1493314271
X-GitHub-Login: ghost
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

`bsd3` https://opensource.org/license/bsd-3-clause/ matches better
