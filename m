From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Home Assistant Custom Component Errata
Date: Sat, 25 Nov 2023 18:06:41 +0000
Message-ID: <269940.rc1405190291@nixpkgs.nixlore.dev>
In-Reply-To: <269940.patch.01616e5331d2@nixpkgs.nixlore.dev>
References: <269940@nixpkgs.nixlore.dev> <269940.patch.01616e5331d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269940#discussion_r1405190291
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/README.md b/pkgs/servers/home-assistant/custom-components/README.md
> @@ -40,12 +40,27 @@ buildHomeAssistantComponent {
> [...]
> +because the owner is `mweinelt` and the domain is `prometheus_sensor`.
> +
> +## Package name
> +
> +The `pname` attribute is a composition of both `owner` and `domain`.
> +
> +Exposing the `domain` attribute separately allows checking for
> +conflicting components at eval time.

Still thinking about how to best implement this.
