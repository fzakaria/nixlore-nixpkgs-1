From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maildir-rank-addr: init at 1.4.1
Date: Mon, 10 Feb 2025 09:41:39 +0000
Message-ID: <364888.rc1948725375@nixpkgs.nixlore.dev>
In-Reply-To: <364888.patch.a88eedeec72e@nixpkgs.nixlore.dev>
References: <364888@nixpkgs.nixlore.dev> <364888.patch.a88eedeec72e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364888#discussion_r1948725375
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maildir-rank-addr/package.nix b/pkgs/by-name/ma/maildir-rank-addr/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +    owner = "ferdinandyb";
> +    repo = "maildir-rank-addr";
> +    tag = "v${version}";
> +    hash = "sha256-LABqd9FojbQUG3c0XBH5ZKsJNPTMEt3Yzn6gpYEWddc=";
> +  };
> +
> +  vendorHash = "sha256-Mqx938j8LwM+bDnrK3V46FFy86JbVoh9Zxr/CA/egk8=";
> +

```suggestion

  nativeInstallCheckInputs = [
    versionCheckHook
  ];
  versionCheckProgramArg = [ "--version" ];
  doInstallCheck = true;

```
