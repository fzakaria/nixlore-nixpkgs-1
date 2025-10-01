From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] navidrome: introduce plugin infrastructure
Date: Wed, 01 Oct 2025 08:55:40 +0000
Message-ID: <424464.rc2393897826@nixpkgs.nixlore.dev>
In-Reply-To: <424464@nixpkgs.nixlore.dev>
References: <424464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424464#discussion_r2393897826
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -10657,12 +10657,12 @@ self: super: with self; {
> [...]
>  
>    openaiauth = callPackage ../development/python-modules/openaiauth { };
>  
> -  openai-agents = callPackage ../development/python-modules/openai-agents { };
> -
>    openant = callPackage ../development/python-modules/openant { };
>  
>    openapi-core = callPackage ../development/python-modules/openapi-core { };

This change is unrelated to your PR, please remove it from the changeset.
