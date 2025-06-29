From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] **/README.md: one sentence per line
Date: Sun, 29 Jun 2025 18:29:54 +0000
Message-ID: <421062.rc2173853781@nixpkgs.nixlore.dev>
In-Reply-To: <421062.patch.b4532efe9388@nixpkgs.nixlore.dev>
References: <421062@nixpkgs.nixlore.dev> <421062.patch.b4532efe9388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421062#discussion_r2173853781
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -626,13 +681,15 @@ We use jbidwatcher as an example for a discontinued project here.
>      ```
>      jbidwatcher: remove
>  
> -    project was discontinued in march 2021. the program does not work anymore because ebay changed the login.
> +    project was discontinued in march 2021.
> +    the program does not work anymore because ebay changed the login.

This is within a codeblock — an example commit message. Was the change intentional?

I assume here, we'd normally do 72char wrapping, although idk if we have official guidance for how to write commit message _bodies_ in nixpkgs?

Either way, I think it's unrelated to _this_ PR.
