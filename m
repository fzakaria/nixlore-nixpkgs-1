From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant: Add adaptive_lighting custom component
Date: Sat, 25 Nov 2023 20:20:29 +0000
Message-ID: <268756.rc1405221397@nixpkgs.nixlore.dev>
In-Reply-To: <268756.rc1399814700@nixpkgs.nixlore.dev>
References: <268756@nixpkgs.nixlore.dev> <268756.rc1399814700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268756#discussion_r1405221397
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

I'm working on a fix over in #269940.
