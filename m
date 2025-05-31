From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deltachat-tauri: init at 2.25.3
Date: Sat, 31 May 2025 05:43:50 +0000
Message-ID: <398998.rc2117330835@nixpkgs.nixlore.dev>
In-Reply-To: <398998.rc2117100896@nixpkgs.nixlore.dev>
References: <398998@nixpkgs.nixlore.dev> <398998.rc2117100896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398998#discussion_r2117330835
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deltachat-tauri/package.nix b/pkgs/by-name/de/deltachat-tauri/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +      python3
> +      wrapGAppsHook4
> +    ];
> +
> +  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
> +    libayatana-appindicator
> +    openssl
> +    webkitgtk_4_1

What's the error message you get without these?
