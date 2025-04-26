From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.brevo-python: init at 1.1.2; python3Packages.june-analytics-python: init at unstable-2022-07-26; python3Packages.livekit-protocol: init at 1.0.2; python3Packages.livekit-api: init at 1.0.2
Date: Sat, 26 Apr 2025 01:49:22 +0000
Message-ID: <400817.rc2061109353@nixpkgs.nixlore.dev>
In-Reply-To: <400817.patch.018fd6276f6e@nixpkgs.nixlore.dev>
References: <400817@nixpkgs.nixlore.dev> <400817.patch.018fd6276f6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400817#discussion_r2061109353
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/livekit-api/default.nix b/pkgs/development/python-modules/livekit-api/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  build-system = [ setuptools ];
> +
> +  dependencies = [
> +    pyjwt
> +    aiohttp
> +    protobuf
> +    types-protobuf

```suggestion
```

We don't need typing packages at runtime.
