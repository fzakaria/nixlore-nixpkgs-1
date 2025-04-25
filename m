From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tzf-rs: init at 1.0.0
Date: Fri, 25 Apr 2025 21:27:23 +0000
Message-ID: <401638.rc2060901127@nixpkgs.nixlore.dev>
In-Reply-To: <401638.patch.6071c86c0081@nixpkgs.nixlore.dev>
References: <401638@nixpkgs.nixlore.dev> <401638.patch.6071c86c0081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401638#discussion_r2060901127
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tz/tzf-rs/package.nix b/pkgs/by-name/tz/tzf-rs/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  };
> +
> +  useFetchCargoVendor = true;
> +  cargoHash = "sha256-9bUQpEP+vc3xwWCicHpl+56OYz3huirSOA4yw1iaxaY=";
> +
> +  meta = with lib; {
> +    description = "A fast timezone finder for Rust";
> +    homepage = "https://github.com/ringsaturn/tzf-rs";

```suggestion
    homepage = "https://github.com/ringsaturn/tzf-rs";
    changelog = "https://github.com/ringsaturn/tzf-rs/releases/tag/v${finalAttrs.version}";
```
