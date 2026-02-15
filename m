From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-car: init at 2.16.0
Date: Sun, 15 Feb 2026 14:43:24 +0000
Message-ID: <423507.rc2809437559@nixpkgs.nixlore.dev>
In-Reply-To: <423507.patch.49c595eeac6d@nixpkgs.nixlore.dev>
References: <423507@nixpkgs.nixlore.dev> <423507.patch.49c595eeac6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423507#discussion_r2809437559
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/go-car/package.nix b/pkgs/by-name/go/go-car/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    libpcap
> +  ];
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +  ];
> +

```suggestion
  nativeInstallCheckInputs = [
    versionCheckHook
  ];
  doInstallCheck = true;
```
I don't know if It has a version flag but if it has one you should do a version check.
