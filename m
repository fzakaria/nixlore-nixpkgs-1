From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.azure-mgmt-media: remove msrestazure dependency
Date: Fri, 06 Dec 2024 06:40:16 +0000
Message-ID: <362148.rc1872675723@nixpkgs.nixlore.dev>
In-Reply-To: <362148.patch.1609d93486c0@nixpkgs.nixlore.dev>
References: <362148@nixpkgs.nixlore.dev> <362148.patch.1609d93486c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362148#discussion_r1872675723
X-GitHub-Login: tomodachi94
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

Non-actionable thing that I found interesting: There are tests, but they require network access to use (so the comment is a lie). https://github.com/Azure/azure-sdk-for-python/tree/azure-mgmt-media_10.2.0/sdk/media/azure-mgmt-media/tests
