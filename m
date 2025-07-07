From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustical: init at 0.4.11
Date: Mon, 07 Jul 2025 18:42:45 +0000
Message-ID: <422997.rc2190805076@nixpkgs.nixlore.dev>
In-Reply-To: <422997.patch.5320b897a0c8@nixpkgs.nixlore.dev>
References: <422997@nixpkgs.nixlore.dev> <422997.patch.5320b897a0c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422997#discussion_r2190805076
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rustical/package.nix b/pkgs/by-name/ru/rustical/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  env.OPENSSL_NO_VENDOR = true;
> +
> +  meta = {
> +    description = "Yet another calendar server aiming to be simple, fast and passwordless";
> +    homepage = "https://github.com/lennart-k/rustical";
> +    changelog = "https://github.com/lennart-k/rustical/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.agpl3Only;

https://github.com/lennart-k/rustical/blob/0e68f1bdced197427f5b7300b2db516e064d8006/Cargo.toml#L9 says it's "or later"
