From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.brevo-python: init at 1.1.2; python3Packages.june-analytics-python: init at unstable-2022-07-26; python3Packages.livekit-protocol: init at 1.0.2; python3Packages.livekit-api: init at 1.0.2
Date: Wed, 23 Apr 2025 08:55:00 +0000
Message-ID: <400817.rc2055577874@nixpkgs.nixlore.dev>
In-Reply-To: <400817.patch.e9c1d0ace89d@nixpkgs.nixlore.dev>
References: <400817@nixpkgs.nixlore.dev> <400817.patch.e9c1d0ace89d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400817#discussion_r2055577874
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/june-analytics-python/default.nix b/pkgs/development/python-modules/june-analytics-python/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    monotonic
> +    backoff
> +  ];
> +
> +  pythonImportsCheck = [ "june" ];
> +
> +  meta = {
> +    description = "The hassle-free way to integrate analytics into any python application";

```suggestion
    description = "Hassle-free way to integrate analytics into any python application";
```
