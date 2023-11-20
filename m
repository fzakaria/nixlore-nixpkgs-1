From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant: Add adaptive_lighting custom component
Date: Mon, 20 Nov 2023 22:12:45 +0000
Message-ID: <268756.rc1399814700@nixpkgs.nixlore.dev>
In-Reply-To: <268756.r1740790519@nixpkgs.nixlore.dev>
References: <268756@nixpkgs.nixlore.dev> <268756.r1740790519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268756#discussion_r1399814700
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/adaptive-lighting/default.nix b/pkgs/servers/home-assistant/custom-components/adaptive-lighting/default.nix
> @@ -0,0 +1,28 @@
> +{ lib
> +, fetchFromGitHub
> +, buildHomeAssistantComponent
> +, home-assistant
> +}:
> +
> +buildHomeAssistantComponent rec {
> +  pname = "adaptive-lighting";

I think the pname should match the domain name. WDYT @graham33 

https://github.com/basnijholt/adaptive-lighting/blob/main/custom_components/adaptive_lighting/manifest.json#L2
