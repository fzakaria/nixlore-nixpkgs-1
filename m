From: "liam-murphy14" <liam-murphy14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.undetected-chromedriver: init at 3.5.4
Date: Sun, 31 Dec 2023 23:54:28 +0000
Message-ID: <277808.rc1438940986@nixpkgs.nixlore.dev>
In-Reply-To: <277808.rc1438752466@nixpkgs.nixlore.dev>
References: <277808@nixpkgs.nixlore.dev> <277808.rc1438752466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277808#discussion_r1438940986
X-GitHub-Login: liam-murphy14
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

Sounds good, I will do that. Thanks for the reviews!
