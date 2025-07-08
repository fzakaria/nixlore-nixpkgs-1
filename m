From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beeref: init at 0.3.3
Date: Tue, 08 Jul 2025 21:04:17 +0000
Message-ID: <421560.rc2193440090@nixpkgs.nixlore.dev>
In-Reply-To: <421560.patch.cb737057b6d6@nixpkgs.nixlore.dev>
References: <421560@nixpkgs.nixlore.dev> <421560.patch.cb737057b6d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421560#discussion_r2193440090
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beeref/package.nix b/pkgs/by-name/be/beeref/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +    repo = "beeref";
> +    tag = "v${version}";
> +    hash = "sha256-GtxiJKj3tlzI1kVXzJg0LNAUcodXSna17ZvAtsAEH4M=";
> +  };
> +
> +  build-system = with python3Packages; [
> +    setuptools
> +    wheel

```suggestion
```
This is not needed.
