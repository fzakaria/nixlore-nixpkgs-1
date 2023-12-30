From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.undetected-chromedriver: init at 3.5.4
Date: Sat, 30 Dec 2023 23:55:59 +0000
Message-ID: <277808.rc1438752466@nixpkgs.nixlore.dev>
In-Reply-To: <277808.patch.f6e856666663@nixpkgs.nixlore.dev>
References: <277808@nixpkgs.nixlore.dev> <277808.patch.f6e856666663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277808#discussion_r1438752466
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/undetected-chromedriver/default.nix b/pkgs/development/python-modules/undetected-chromedriver/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    homepage = "https://github.com/UltrafunkAmsterdam/undetected-chromedriver";
> +    changelog = "https://github.com/ultrafunkamsterdam/undetected-chromedriver/blob/master/README.md";
> +    license = licenses.gpl3Only;
> +    description = ''
> +      Selenium.webdriver.Chrome replacement with compatiblity for Brave, and other Chromium based browsers.
> +    '';
> +    maintainers = with maintainers; [ liammurphy14 ];
> +  };

Not sure whether this should specify `sourceProvenance = [ sourceTypes.binaryNativeCode ]` if the software downloads a binary driver (https://github.com/ultrafunkamsterdam/undetected-chromedriver/blob/master/README.md?plain=1#L7).

@amjoseph-nixpkgs @risicle ?
