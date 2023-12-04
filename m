From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant: Add adaptive_lighting custom component
Date: Mon, 04 Dec 2023 21:28:59 +0000
Message-ID: <268756.rc1414523608@nixpkgs.nixlore.dev>
In-Reply-To: <268756.rc1399814700@nixpkgs.nixlore.dev>
References: <268756@nixpkgs.nixlore.dev> <268756.rc1399814700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268756#discussion_r1414523608
X-GitHub-Login: SuperSandro2000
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

Can't we apply normal python normalization here?
