From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fastqc: init at 0.12.1
Date: Mon, 11 Mar 2024 09:17:10 +0000
Message-ID: <294891.rc1519369489@nixpkgs.nixlore.dev>
In-Reply-To: <294891.patch.00af52229ec3@nixpkgs.nixlore.dev>
References: <294891@nixpkgs.nixlore.dev> <294891.patch.00af52229ec3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294891#discussion_r1519369489
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fastqc/package.nix b/pkgs/by-name/fa/fastqc/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +    - Providing a quick overview to tell you in which areas there may be problems
> +    - Summary graphs and tables to quickly assess your data
> +    - Export of results to an HTML based permanent report
> +    - Offline operation to allow automated generation of reports without running the interactive application
> +    '';
> +    homepage = "https://www.bioinformatics.babraham.ac.uk/projects/fastqc/";
> +    sourceProvenance = [ sourceTypes.binaryNativeCode ];
> +    license = with licenses; [ gpl3Plus asl20 ];

I can confirm `gpl3Plus`, but I'm not sure where the license statement is for `asl20`.
