From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.genie-partner-sdk: init at 1.0.3
Date: Fri, 14 Jun 2024 10:51:45 +0000
Message-ID: <319681.rc1639648408@nixpkgs.nixlore.dev>
In-Reply-To: <319681.rc1639069980@nixpkgs.nixlore.dev>
References: <319681@nixpkgs.nixlore.dev> <319681.rc1639069980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319681#discussion_r1639648408
X-GitHub-Login: mweinelt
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

Wow, that is super annoying. Looks like it originates here: https://github.com/kolappannathan/closed-source-license.

Doesn't "All rights reserved" imply that we cannot redistribute it?
