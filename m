From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs/release-notes: document deprecations in Go ecosystem
Date: Fri, 18 Oct 2024 09:04:01 +0000
Message-ID: <349482.rc1806153883@nixpkgs.nixlore.dev>
In-Reply-To: <349482.patch.1ddf2d83e38a@nixpkgs.nixlore.dev>
References: <349482@nixpkgs.nixlore.dev> <349482.patch.1ddf2d83e38a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349482#discussion_r1806153883
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
> @@ -627,6 +627,10 @@
>    `goModules`, `modRoot`, `vendorHash`, `deleteVendor`, and `proxyVendor` are now passed as derivation attributes.
>    `goModules` and `vendorHash` are no longer placed under `passthru`.
>  
> +- `buildFlags`/`buildFlagsArray` on `buildGoModule` have been deprecated. 24.11 is the last release where `buildGoModule` accepts these flags (while throwing a warning).

I think it might make sense to show what's the alternative here (or to link the relevant section of the manual).
