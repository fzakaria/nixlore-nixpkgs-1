From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lha: unstable-2021-01-07 -> unstable-2024-11-27
Date: Sun, 12 Jan 2025 04:32:40 +0000
Message-ID: <372014.rc1912365398@nixpkgs.nixlore.dev>
In-Reply-To: <372014.patch.fd1cc0746a81@nixpkgs.nixlore.dev>
References: <372014@nixpkgs.nixlore.dev> <372014.patch.fd1cc0746a81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372014#discussion_r1912365398
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lh/lha/package.nix b/pkgs/by-name/lh/lha/package.nix
> @@ -7,27 +7,30 @@
> [...]
>      description = "LHa is an archiver and compressor using the LZSS and Huffman encoding compression algorithms";
> -    platforms = platforms.unix;
> -    maintainers = [ maintainers.sander ];
> -    # Some of the original LhA code has been rewritten and the current author
> +    platforms = lib.platforms.unix;
> +    maintainers = with lib.maintainers; [
> +      sander
> +      momeemt

Please add yourself in another commit.
