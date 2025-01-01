From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] restate: init at 1.1.6
Date: Wed, 01 Jan 2025 20:25:17 +0000
Message-ID: <367466.rc1900456435@nixpkgs.nixlore.dev>
In-Reply-To: <367466.patch.f837172930e0@nixpkgs.nixlore.dev>
References: <367466@nixpkgs.nixlore.dev> <367466.patch.f837172930e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367466#discussion_r1900456435
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/restate/package.nix b/pkgs/by-name/re/restate/package.nix
> @@ -0,0 +1,119 @@
> [...]
> +    cacert
> +  ];
> +
> +  useNextest = true;
> +  # Feature resolution seems to be failing due to this https://github.com/rust-lang/cargo/issues/7754
> +  auditable = false;
> +
> +  nativeInstallCheckInputs = [

```suggestion
  auditable = false;

  __darwinAllowLocalNetworking = true;

  nativeInstallCheckInputs = [
```
