From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.brevo-python: init at 1.1.2; python3Packages.june-analytics-python: init at unstable-2022-07-26; python3Packages.livekit-protocol: init at 1.0.2; python3Packages.livekit-api: init at 1.0.2
Date: Sat, 26 Apr 2025 01:51:59 +0000
Message-ID: <400817.rc2061110566@nixpkgs.nixlore.dev>
In-Reply-To: <400817.patch.5ea7c0bd7cd3@nixpkgs.nixlore.dev>
References: <400817@nixpkgs.nixlore.dev> <400817.patch.5ea7c0bd7cd3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400817#discussion_r2061110566
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/livekit-protocol/default.nix b/pkgs/development/python-modules/livekit-protocol/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "livekit";
> +    repo = "python-sdks";
> +    tag = "protocol-v${version}";
> +    hash = "sha256-opYF9BmZ8reuyo6IeBjdJC6YQGypnWGHLSY3phJ4cxQ=";
> +    fetchSubmodules = true;

The code does not look like it requires the gitmodules for this package.

```suggestion
```

and invalidate the hash.
