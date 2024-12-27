From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pgpy: fix build
Date: Fri, 27 Dec 2024 09:26:57 +0000
Message-ID: <368110.rc1898391143@nixpkgs.nixlore.dev>
In-Reply-To: <368110.rc1898385155@nixpkgs.nixlore.dev>
References: <368110@nixpkgs.nixlore.dev> <368110.rc1898385155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368110#discussion_r1898391143
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pgpy/default.nix b/pkgs/development/python-modules/pgpy/default.nix
> @@ -7,6 +7,7 @@
>    pyasn1,
>    cryptography,
>    pytestCheckHook,
> +  standard-imghdr,

I see https://github.com/SecurityInnovation/PGPy/pull/443/files So It is of course a better way. However, do you think standard-imghdr is suitable for nixpkgs?
