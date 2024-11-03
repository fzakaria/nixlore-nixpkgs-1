From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: revise Darwin SDK documentation
Date: Sun, 03 Nov 2024 17:34:02 +0000
Message-ID: <353439.rc1827028854@nixpkgs.nixlore.dev>
In-Reply-To: <353439.patch.b8b4cdc90390@nixpkgs.nixlore.dev>
References: <353439@nixpkgs.nixlore.dev> <353439.patch.b8b4cdc90390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353439#discussion_r1827028854
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/platform-notes.chapter.md b/doc/stdenv/platform-notes.chapter.md
> @@ -140,81 +118,61 @@ Some common issues when packaging software for Darwin:
> [...]
> -  # Qt 6 specifies a minimum version of 12.0, so the minimum version resolves to 12.0.
> -  ```
> +##### Propagating a `darwinMinVersionHook`
>  
> +This follows the same guidelines as for propagating an SDK. In general, don’t.
>  
> -- You should rely on the default SDK when possible. If a package specifies a required SDK version, use that version (e.g., libuv requires 11.0, so it should use `apple-sdk_11`). When a package supports multiple SDKs, determine which SDK package to use based on the following rules of thumb:
> +#### Picking an SDK version

I think this can go above to address my earlier concern and because it’s a lot more common than specifying a minimum version or propagating anything.
