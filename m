From: "soyouzpanda" <soyouzpanda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.brevo-python: init at 1.1.2; python3Packages.june-analytics-python: init at unstable-2022-07-26; python3Packages.livekit-protocol: init at 1.0.2; python3Packages.livekit-api: init at 1.0.2
Date: Thu, 24 Apr 2025 08:18:09 +0000
Message-ID: <400817.rc2057826346@nixpkgs.nixlore.dev>
In-Reply-To: <400817.rc2055575830@nixpkgs.nixlore.dev>
References: <400817@nixpkgs.nixlore.dev> <400817.rc2055575830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400817#discussion_r2057826346
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/brevo-python/default.nix b/pkgs/development/python-modules/brevo-python/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    python-dateutil
> +    setuptools
> +    six
> +    urllib3
> +  ];
> +
> +  pythonImportsCheck = [ "brevo_python" ];
> +

why do you want to disable the check phase?
