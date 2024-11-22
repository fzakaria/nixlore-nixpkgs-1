From: "Kamillaova" <Kamillaova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushellPlugins.strutils: init at 0.10.0
Date: Fri, 22 Nov 2024 21:51:19 +0000
Message-ID: <350587.rc1854767257@nixpkgs.nixlore.dev>
In-Reply-To: <350587.patch.e9cbde40999b@nixpkgs.nixlore.dev>
References: <350587@nixpkgs.nixlore.dev> <350587.patch.e9cbde40999b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350587#discussion_r1854767257
X-GitHub-Login: Kamillaova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/nushell/plugins/strutils.nix b/pkgs/shells/nushell/plugins/strutils.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "A nushell plugin that implements additional string utilities beyond the built-in commands";
> +    mainProgram = "nu_plugin_strutils";
> +    homepage = "https://github.com/fdncred/nu_plugin_strutils";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ aftix ];
> +    platforms = with platforms; all;

```suggestion
    platforms = platforms.all;
```
