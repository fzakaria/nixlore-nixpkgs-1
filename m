From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phpdocumentor: format with nixfmt-rfc-style; switch to buildComposerProject2
Date: Tue, 20 Aug 2024 21:21:20 +0000
Message-ID: <336145.rc1723991205@nixpkgs.nixlore.dev>
In-Reply-To: <336145.rc1723957298@nixpkgs.nixlore.dev>
References: <336145@nixpkgs.nixlore.dev> <336145.rc1723957298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336145#discussion_r1723991205
X-GitHub-Login: drupol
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

I quickly did this: 
![image](https://github.com/user-attachments/assets/28f6c2a9-c8e3-41f3-8f0f-2be2f1a31512)

But I will continue tomorrow... if you find anything in the meantime, open a PR to fix the issue in the builder.
