From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pgpy: fix build
Date: Fri, 27 Dec 2024 08:54:57 +0000
Message-ID: <368110.rc1898372160@nixpkgs.nixlore.dev>
In-Reply-To: <368110@nixpkgs.nixlore.dev>
References: <368110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368110#discussion_r1898372160
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/standard-imghdr/default.nix b/pkgs/development/python-modules/standard-imghdr/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    pytestCheckHook
> +  ];
> +
> +  meta = {
> +    homepage = "https://github.com/youknowone/python-deadlib";
> +    platforms = lib.platforms.unix;
> +    maintainers = with lib.maintainers; [ bot-wxt1221 ];
> +    description = "Standard library imghdr redistribution.";

```suggestion
    description = "Standard library imghdr redistribution";
```
