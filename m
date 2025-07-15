From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfid: 0.2.8 -> 0.2.10
Date: Tue, 15 Jul 2025 12:13:19 +0000
Message-ID: <425378.rc2207315376@nixpkgs.nixlore.dev>
In-Reply-To: <425378.rc2207306072@nixpkgs.nixlore.dev>
References: <425378@nixpkgs.nixlore.dev> <425378.rc2207306072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425378#discussion_r2207315376
X-GitHub-Login: D3vil0p3r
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

I like your point of view. Let me just to update the file and to squash commits.
