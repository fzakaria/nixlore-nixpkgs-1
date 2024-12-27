From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pgpy: fix build
Date: Fri, 27 Dec 2024 10:00:54 +0000
Message-ID: <368110.rc1898409831@nixpkgs.nixlore.dev>
In-Reply-To: <368110.rc1898385155@nixpkgs.nixlore.dev>
References: <368110@nixpkgs.nixlore.dev> <368110.rc1898385155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368110#discussion_r1898409831
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pgpy/default.nix b/pkgs/development/python-modules/pgpy/default.nix
> @@ -7,6 +7,7 @@
>    pyasn1,
>    cryptography,
>    pytestCheckHook,
> +  standard-imghdr,

That patch is so small that it seems like a winning option to me. (PR 443)

Distutils is just too widely used it will take a while to remove. Imhdr is old and unmaintained so should only be added when it's the least effort required option
