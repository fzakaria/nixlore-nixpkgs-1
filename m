From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] cargo-tauri.hook: init
Date: Tue, 03 Sep 2024 16:38:16 +0000
Message-ID: <335751.rc1742370370@nixpkgs.nixlore.dev>
In-Reply-To: <335751.patch.b833d6a1d3ec@nixpkgs.nixlore.dev>
References: <335751@nixpkgs.nixlore.dev> <335751.patch.b833d6a1d3ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335751#discussion_r1742370370
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-tauri/hook.sh b/pkgs/by-name/ca/cargo-tauri/hook.sh
> @@ -0,0 +1,125 @@
> [...]
> +    fi
> +
> +    if [ -n "${cargoBuildNoDefaultFeatures-}" ]; then
> +        cargoBuildNoDefaultFeaturesFlag=--no-default-features
> +    fi
> +
> +    if [ -n "${cargoBuildFeatures-}" ]; then
> +        if [ -n "$__structuredAttrs" ]; then

Is there any user that sets `__structuredAttrs` today?
