From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fastqc: init at 0.12.1
Date: Mon, 11 Mar 2024 09:14:57 +0000
Message-ID: <294891.rc1519366554@nixpkgs.nixlore.dev>
In-Reply-To: <294891.patch.00af52229ec3@nixpkgs.nixlore.dev>
References: <294891@nixpkgs.nixlore.dev> <294891.patch.00af52229ec3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294891#discussion_r1519366554
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fastqc/package.nix b/pkgs/by-name/fa/fastqc/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +    - Offline operation to allow automated generation of reports without running the interactive application
> +    '';
> +    homepage = "https://www.bioinformatics.babraham.ac.uk/projects/fastqc/";
> +    sourceProvenance = [ sourceTypes.binaryNativeCode ];
> +    license = with licenses; [ gpl3Plus asl20 ];
> +    maintainers = [ maintainers.dflores ];
> +    mainProgram = "fastqc";
> +    platforms = platforms.linux ++ platforms.darwin;

Can we adopt `platforms.unix`?
