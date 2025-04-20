From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redu: init at 0.2.12
Date: Sun, 20 Apr 2025 04:51:12 +0000
Message-ID: <400198.rc2051634521@nixpkgs.nixlore.dev>
In-Reply-To: <400198.patch.56fd5e18831f@nixpkgs.nixlore.dev>
References: <400198@nixpkgs.nixlore.dev> <400198.patch.56fd5e18831f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400198#discussion_r2051634521
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/redu/package.nix b/pkgs/by-name/re/redu/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  cargoHash = "sha256-Rp8y2tBnpzBVEoLP4fTMulIJpu1j2TpJNh5M9kjnuEo=";
> +
> +  env.RUSTC_BOOTSTRAP = 1;
> +
> +  meta = {
> +    description = "ncdu for your restic repo";
> +    homepage = "https://github.com/drdo/redu";

```suggestion
    homepage = "https://github.com/drdo/redu";
    changelog = "https://github.com/drdo/redu/releases/tag/v${finalAttrs.version}";
```
