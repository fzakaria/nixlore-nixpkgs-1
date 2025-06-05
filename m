From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Rust/default-crate-overrides: add overrides for more Rust crates
Date: Thu, 05 Jun 2025 06:38:52 +0000
Message-ID: <413864.rc2128066344@nixpkgs.nixlore.dev>
In-Reply-To: <413864.patch.51083c77a809@nixpkgs.nixlore.dev>
References: <413864@nixpkgs.nixlore.dev> <413864.patch.51083c77a809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413864#discussion_r2128066344
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/default-crate-overrides.nix b/pkgs/build-support/rust/default-crate-overrides.nix
> @@ -20,6 +20,7 @@
>    gmp,
>    gobject-introspection,
>    graphene,
> +  gst_all_1,

```suggestion
  gst_all_1,
  gst_plugins,
```
Since you use it below
