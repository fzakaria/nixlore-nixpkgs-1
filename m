From: "Smona" <Smona@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] datadog-agent: 7.50.3 -> 7.56.2
Date: Sun, 08 Dec 2024 00:18:18 +0000
Message-ID: <358927.rc1874584396@nixpkgs.nixlore.dev>
In-Reply-To: <358927.rc1874516772@nixpkgs.nixlore.dev>
References: <358927@nixpkgs.nixlore.dev> <358927.rc1874516772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358927#discussion_r1874584396
X-GitHub-Login: Smona
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/dd-agent/integrations-core.nix b/pkgs/tools/networking/dd-agent/integrations-core.nix
> @@ -33,7 +33,7 @@
>  #
>  # [1]: https://github.com/DataDog/integrations-core
>  
> -{ pkgs, python, extraIntegrations ? {} }:
> +{ pkgs, python, extraIntegrations ? { }, }:

it is a little unusual. i was thinking about refactoring the integrations but didn't end up figuring out a way to improve them.

EDIT: i see you made some improvements, thanks for that!
