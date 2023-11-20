From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant: Add adaptive_lighting custom component
Date: Mon, 20 Nov 2023 22:10:52 +0000
Message-ID: <268756.rc1399813336@nixpkgs.nixlore.dev>
In-Reply-To: <268756.patch.2f72303d3cce@nixpkgs.nixlore.dev>
References: <268756@nixpkgs.nixlore.dev> <268756.patch.2f72303d3cce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268756#discussion_r1399813336
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/default.nix b/pkgs/servers/home-assistant/custom-components/default.nix
> @@ -3,4 +3,5 @@
>  
>  {
>    prometheus-sensor = callPackage ./prometheus-sensor {};
> +  adaptive-lighting = callPackage ./adaptive-lighting {};

Please add new items sorted alphabetically.
