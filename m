From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfid: 0.2.8 -> 0.2.10
Date: Tue, 15 Jul 2025 12:08:22 +0000
Message-ID: <425378.rc2207306072@nixpkgs.nixlore.dev>
In-Reply-To: <425378.patch.eed9bd2ce2f9@nixpkgs.nixlore.dev>
References: <425378@nixpkgs.nixlore.dev> <425378.patch.eed9bd2ce2f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425378#discussion_r2207306072
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdfid/package.nix b/pkgs/by-name/pd/pdfid/package.nix
> @@ -6,13 +6,18 @@
>    makeBinaryWrapper,
>  }:
>  
> +let
> +  version = "0.2.10";
> +  _version = builtins.replaceStrings ["."] ["_"] version;

I don't think creating an intermediary variable, used only once is necessary. Don't you think ?
