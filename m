From: "Cameo007" <Cameo007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] andcli: init at 2.1.3
Date: Fri, 23 May 2025 16:59:36 +0000
Message-ID: <404465.rc2105045952@nixpkgs.nixlore.dev>
In-Reply-To: <404465.rc2104557694@nixpkgs.nixlore.dev>
References: <404465@nixpkgs.nixlore.dev> <404465.rc2104557694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404465#discussion_r2105045952
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/andcli/package.nix b/pkgs/by-name/an/andcli/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +    owner = "tjblackheart";
> +    repo = "andcli";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-MfhChaowSkCggeyubYdlcmU3+dd+yXlVrgdr85xjlI8=";
> +  };
> +
> +  vendorHash = "sha256-C5XW3nxTUjcH6YaFYSxuKdtMF5SvrbOjErWIQXNwSJA=";
> +

Using this results in
```
Did not find version 2.1.3 in the output of the command /nix/store/vw1h3ss4023biind5djivw7xrrnlr5yg-andcli-2.1.3/bin/andcli --version
       > andcli: can not read directory: neither $XDG_CONFIG_HOME nor $HOME are defined
```

But the manual says that using testers.testVersion is recommended in this case.
