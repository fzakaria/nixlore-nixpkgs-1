From: "piotrkwiecinski" <piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phpdocumentor: format with nixfmt-rfc-style; switch to buildComposerProject2
Date: Tue, 20 Aug 2024 20:53:07 +0000
Message-ID: <336145.rc1723965135@nixpkgs.nixlore.dev>
In-Reply-To: <336145.rc1723957298@nixpkgs.nixlore.dev>
References: <336145@nixpkgs.nixlore.dev> <336145.rc1723957298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336145#discussion_r1723965135
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/phpdocumentor/package.nix b/pkgs/by-name/ph/phpdocumentor/package.nix
> @@ -15,7 +16,7 @@ php.buildComposerProject (finalAttrs: {
>      hash = "sha256-zpAKygpxyKYfefa5ag76saTSQNLon/v3rYkl0Nj2+FM=";
>    };
>  
> -  vendorHash = "sha256-VNlAzWueF7ZXBpr9RrJghMPrAUof7f1DCh1osFIwFfs=";
> +  vendorHash = "sha256-PJ5D48C1JThXblMlADm7YqI1iITsK/MYZW1fpkNr+54=";

I run a build with empty hash and got different value `sha256-NfG69h0QIh/uOVi8Yi274ZK+sWvpEbiUrTd/ifStA7w=` in meantime. Maybe it's non-deterministic for some reason?
