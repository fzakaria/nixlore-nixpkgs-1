From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.azure-mgmt-media: remove msrestazure dependency
Date: Fri, 06 Dec 2024 16:11:04 +0000
Message-ID: <362148.rc1873612938@nixpkgs.nixlore.dev>
In-Reply-To: <362148.rc1872675723@nixpkgs.nixlore.dev>
References: <362148@nixpkgs.nixlore.dev> <362148.rc1872675723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362148#discussion_r1873612938
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/azure-mgmt-media/default.nix b/pkgs/development/python-modules/azure-mgmt-media/default.nix
> @@ -2,42 +2,42 @@
> [...]
> -    msrestazure
>      azure-common
>      azure-mgmt-core
> +    typing-extensions
>    ];
>  
>    # has no tests
>    doCheck = false;

I'll update the comment. I'm pretty sure the comments are from some sort of template that was copied to make all of these, but it may not be accurate anymore after years of updates.
