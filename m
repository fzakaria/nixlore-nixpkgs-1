From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Depthaiv3 alpha15
Date: Thu, 22 May 2025 22:03:34 +0000
Message-ID: <402019.rc2103459675@nixpkgs.nixlore.dev>
In-Reply-To: <402019.r2862654393@nixpkgs.nixlore.dev>
References: <402019@nixpkgs.nixlore.dev> <402019.r2862654393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402019#discussion_r2103459675
X-GitHub-Login: Pandapip1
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

Is there a reason this version bump is included in this PR?
