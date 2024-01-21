From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.gpio: init at 0.0.2
Date: Sun, 21 Jan 2024 01:05:43 +0000
Message-ID: <282370.rc1460698912@nixpkgs.nixlore.dev>
In-Reply-To: <282370.patch.ed211ff44369@nixpkgs.nixlore.dev>
References: <282370@nixpkgs.nixlore.dev> <282370.patch.ed211ff44369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282370#discussion_r1460698912
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/gpio/default.nix b/pkgs/servers/home-assistant/custom-components/gpio/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +, buildHomeAssistantComponent
> +, fetchFromGitea
> +}:
> +
> +buildHomeAssistantComponent rec {
> +  owner = "raboof";
> +  domain = "gpio";
> +  version = "fe6adc4d7f7ac9a823ca7e2aecb7097d0417e5b7";

Please tag a release, if you want to bring it into nixpkgs.
