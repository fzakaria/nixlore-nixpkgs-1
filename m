From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant: Add adaptive_lighting custom component
Date: Mon, 20 Nov 2023 23:02:50 +0000
Message-ID: <268756.rc1399849191@nixpkgs.nixlore.dev>
In-Reply-To: <268756.rc1399814700@nixpkgs.nixlore.dev>
References: <268756@nixpkgs.nixlore.dev> <268756.rc1399814700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268756#discussion_r1399849191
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

Yeah, if we decide that way the prometheus sensor should be fixed. Not sure yet tbh.
