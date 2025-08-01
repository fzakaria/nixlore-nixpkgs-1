From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] honey-home: init at 0-unstable-2022-10-25
Date: Fri, 01 Aug 2025 09:38:14 +0000
Message-ID: <410606.rc2247466985@nixpkgs.nixlore.dev>
In-Reply-To: <410606.patch.e055c89829cb@nixpkgs.nixlore.dev>
References: <410606@nixpkgs.nixlore.dev> <410606.patch.e055c89829cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410606#discussion_r2247466985
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/honey-home/package.nix b/pkgs/by-name/ho/honey-home/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +      hash = "sha256-m8dyCoudTJDfP0KGcoA0Xj5LmRwN/8YOfEwiwCa8sOE=";
> +      fetchSubmodules = true;
> +    }).overrideAttrs
> +      (_: {
> +        GIT_CONFIG_COUNT = 1;
> +        GIT_CONFIG_KEY_0 = "url.https://github.com/.insteadOf";
> +        GIT_CONFIG_VALUE_0 = "git@github.com:";
> +      });

Why is this needed? Please add a comment.
