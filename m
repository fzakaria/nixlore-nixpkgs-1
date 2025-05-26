From: "phodina" <phodina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Depthaiv3 alpha15
Date: Mon, 26 May 2025 20:49:37 +0000
Message-ID: <402019.rc2107841747@nixpkgs.nixlore.dev>
In-Reply-To: <402019.rc2103459675@nixpkgs.nixlore.dev>
References: <402019@nixpkgs.nixlore.dev> <402019.rc2103459675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402019#discussion_r2107841747
X-GitHub-Login: phodina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/solis-sensor/package.nix b/pkgs/servers/home-assistant/custom-components/solis-sensor/package.nix
> @@ -9,13 +9,13 @@
>  buildHomeAssistantComponent rec {
>    owner = "hultenvp";
>    domain = "solis";
> -  version = "3.9.2";
> +  version = "3.11.0";

Just mistake during rebase.
