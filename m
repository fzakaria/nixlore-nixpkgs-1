From: "DataHearth" <DataHearth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spacedrive: 0.2.14 -> 0.3.1
Date: Mon, 17 Jun 2024 23:04:32 +0000
Message-ID: <320423.rc1643516024@nixpkgs.nixlore.dev>
In-Reply-To: <320423.rc1643425178@nixpkgs.nixlore.dev>
References: <320423@nixpkgs.nixlore.dev> <320423.rc1643425178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320423#discussion_r1643516024
X-GitHub-Login: DataHearth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spacedrive/package.nix b/pkgs/by-name/sp/spacedrive/package.nix
> @@ -1,73 +1,132 @@
> [...]
> +      passthru
> +      ;
> +
> +    sourceRoot = "Spacedrive.app";
> +
> +    nativeBuildInputs = [ undmg ];
> +
> +    installPhase = ''

Yup, mb, I totally forget it when I did it and it passed the review. But no longer cannot validate darwin packages. I no longer have a MacOS system at hands ^^.
