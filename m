From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] recuperabit: init at 1.1.6-unstable-2025-03-02
Date: Tue, 03 Jun 2025 05:40:42 +0000
Message-ID: <412370.rc2122757425@nixpkgs.nixlore.dev>
In-Reply-To: <412370.patch.009821d6b2d0@nixpkgs.nixlore.dev>
References: <412370@nixpkgs.nixlore.dev> <412370.patch.009821d6b2d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412370#discussion_r2122757425
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/recuperabit/package.nix b/pkgs/by-name/re/recuperabit/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    rev = "f762099345ba8a6c7388253ee8c0c6b2284d30b9";
> +    hash = "sha256-1johhRBvFA3PszoEAulwnhV1ApsedzIC0aJSgUrgUX4=";
> +  };
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/share

```suggestion
    mkdir -p $out/bin
    mkdir -p $out/share
```

I can build after creating directory again
