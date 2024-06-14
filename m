From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.genie-partner-sdk: init at 1.0.3
Date: Fri, 14 Jun 2024 00:22:23 +0000
Message-ID: <319681.rc1639069980@nixpkgs.nixlore.dev>
In-Reply-To: <319681.patch.fc57dc5e872d@nixpkgs.nixlore.dev>
References: <319681@nixpkgs.nixlore.dev> <319681.patch.fc57dc5e872d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319681#discussion_r1639069980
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

I believe this is the nixpkgs equivalent for the license: https://github.com/Genie-Garage/aladdin-python-sdk/blob/main/LICENSE
