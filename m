From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.pydevccu: 0.1.10 -> 0.1.11
Date: Wed, 04 Jun 2025 22:34:14 +0000
Message-ID: <414073.rc2127547852@nixpkgs.nixlore.dev>
In-Reply-To: <414073.patch.14e063a3f93a@nixpkgs.nixlore.dev>
References: <414073@nixpkgs.nixlore.dev> <414073.patch.14e063a3f93a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414073#discussion_r2127547852
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/homematicip_local/package.nix b/pkgs/servers/home-assistant/custom-components/homematicip_local/package.nix
> @@ -9,13 +9,13 @@
>  buildHomeAssistantComponent rec {
>    owner = "SukramJ";
>    domain = "homematicip_local";
> -  version = "1.83.0";
> +  version = "1.84.0b2";

Let's wait until there's a proper release.
