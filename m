From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.genie-partner-sdk: init at 1.0.3
Date: Fri, 14 Jun 2024 15:33:30 +0000
Message-ID: <319681.rc1640001822@nixpkgs.nixlore.dev>
In-Reply-To: <319681.rc1639069980@nixpkgs.nixlore.dev>
References: <319681@nixpkgs.nixlore.dev> <319681.rc1639069980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319681#discussion_r1640001822
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/genie-partner-sdk/default.nix b/pkgs/development/python-modules/genie-partner-sdk/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  doCheck = false;
> +
> +  pythonImportsCheck = [ "genie_partner_sdk" ];
> +
> +  meta = with lib; {
> +    description = "An SDK to interact with the AladdinConnect (or OHD) partner API";
> +    homepage = "https://github.com/Genie-Garage/aladdin-python-sdk";
> +    license = licenses.unfreeRedistributable;

Okay, I'm going to open an issue upstream in Home Assistant to clarify, because the Home Assistant container image also redistributes this package. See `/usr/local/lib/python3.12/site-packages/genie_partner_sdk-1.0.2.dist-info/licenses/LICENSE` in `ghcr.io/home-assistant/home-assistant`
