From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcloud: fix download link
Date: Thu, 12 Dec 2024 09:45:52 +0000
Message-ID: <364293.rc1881732309@nixpkgs.nixlore.dev>
In-Reply-To: <364293.patch.fcadbd2854fc@nixpkgs.nixlore.dev>
References: <364293@nixpkgs.nixlore.dev> <364293.patch.fcadbd2854fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364293#discussion_r1881732309
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pc/pcloud/package.nix b/pkgs/by-name/pc/pcloud/package.nix
> @@ -39,12 +39,12 @@
> [...]
>    version = "1.14.8";
> -  code = "XZ6qNX5ZgodGJnOmGT5jY4UaBxqEVVbaUzGX";
> +  code = "XZxqNX5Z7nKd4XMTlkbMbnuRDuhyfL1g5efk";
>  
>    # Archive link's codes: https://www.pcloud.com/release-notes/linux.html
>    src = fetchzip {
>      url = "https://api.pcloud.com/getpubzip?code=${code}&filename=pcloud-${version}.zip";
> -    hash = "sha256-o26HI1v6VzF14d261M1rWp8wlM4O6uL4YJ/cmkwqRXU=";

The link is not changed?
