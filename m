From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] passmenu-otp: init at 0-unstable-2019-04-21
Date: Thu, 17 Jul 2025 01:12:22 +0000
Message-ID: <395028.rc2211932518@nixpkgs.nixlore.dev>
In-Reply-To: <395028.patch.0fb2c445002c@nixpkgs.nixlore.dev>
References: <395028@nixpkgs.nixlore.dev> <395028.patch.0fb2c445002c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395028#discussion_r2211932518
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/passmenu-otp/package.nix b/pkgs/by-name/pa/passmenu-otp/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    rev = "2623a0845cc2bb68b636a743862693fce9ec8b02";
> +    hash = "sha256-2EGomeK/p3uVfgho5xGR11ovJQ2q3cPZoFG+z88DyxA=";
> +  };
> +
> +  buildInputs = with pkgs; [
> +    dmenu
> +    pass
> +  ];

```suggestion
  buildInputs = [
    dmenu
    pass
  ];
```
