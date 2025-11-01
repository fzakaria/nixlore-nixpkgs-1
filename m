From: "CathalMullan" <CathalMullan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dioxus-cli: 0.6.3 -> 0.7.1
Date: Sat, 01 Nov 2025 18:12:13 +0000
Message-ID: <407060.rc2483823980@nixpkgs.nixlore.dev>
In-Reply-To: <407060.rc2483819469@nixpkgs.nixlore.dev>
References: <407060@nixpkgs.nixlore.dev> <407060.rc2483819469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407060#discussion_r2483823980
X-GitHub-Login: CathalMullan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/dioxus-cli/package.nix b/pkgs/by-name/di/dioxus-cli/package.nix
> @@ -1,77 +1,86 @@
> [...]
>    pkg-config,
> -  rustfmt,
>    cacert,
>    openssl,
> +  rustfmt,
>    nix-update-script,
>    testers,
>    dioxus-cli,

And we also use it to build 2 versions of the CLI so that both get cached, via the `withTelemetry` passthru test. Not sure if this use-case could be replaced with `finalAttrs.finalPackage`.
