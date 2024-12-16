From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/godns: init module
Date: Mon, 16 Dec 2024 20:12:11 +0000
Message-ID: <348290.rc1887529290@nixpkgs.nixlore.dev>
In-Reply-To: <348290.patch.a890891acc04@nixpkgs.nixlore.dev>
References: <348290@nixpkgs.nixlore.dev> <348290.patch.a890891acc04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348290#discussion_r1887529290
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/godns.nix b/nixos/modules/services/networking/godns.nix
> @@ -0,0 +1,87 @@
> [...]
> +        If set, this option overrides the configuration provided by the `config`
> +        option. This is particularly useful for specifying sensitive values like
> +        the `login_token` for API providers. For generating a configuration file
> +        with secrets, consider using [sops-nix templates][1].
> +
> +        [1]: https://github.com/Mic92/sops-nix?tab=readme-ov-file#templates
> +      '';
> +      type = types.nullOr types.path;

```suggestion
      type = types.path;
```
