From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nbqa: add passthru.withTools
Date: Mon, 23 Sep 2024 08:09:21 +0000
Message-ID: <343632.rc1770943334@nixpkgs.nixlore.dev>
In-Reply-To: <343632.patch.479a1a6c167a@nixpkgs.nixlore.dev>
References: <343632@nixpkgs.nixlore.dev> <343632.patch.479a1a6c167a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343632#discussion_r1770943334
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nb/nbqa/package.nix b/pkgs/by-name/nb/nbqa/package.nix
> @@ -7,93 +7,111 @@
>    ruff,
>  
>    # tests
> -  versionCheckHook
> +  versionCheckHook,

Comma should be added in the previous commit.
