From: "pcboy" <pcboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.textual: 0.86.1 -> 1.0.0
Date: Thu, 02 Jan 2025 08:19:36 +0000
Message-ID: <370103.rc1900632880@nixpkgs.nixlore.dev>
In-Reply-To: <370103.rc1900595081@nixpkgs.nixlore.dev>
References: <370103@nixpkgs.nixlore.dev> <370103.rc1900595081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370103#discussion_r1900632880
X-GitHub-Login: pcboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/textual/default.nix b/pkgs/development/python-modules/textual/default.nix
> @@ -7,6 +7,7 @@
>    platformdirs,
>    poetry-core,
>    pytest-aiohttp,
> +  pytest-asyncio,

You are right, forgot to remove. :+1:
