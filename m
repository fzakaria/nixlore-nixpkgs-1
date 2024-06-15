From: "dani0854" <dani0854@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracetest: init at 0.15.3
Date: Sat, 15 Jun 2024 23:50:37 +0000
Message-ID: <275406.rc1641580621@nixpkgs.nixlore.dev>
In-Reply-To: <275406.rc1641578779@nixpkgs.nixlore.dev>
References: <275406@nixpkgs.nixlore.dev> <275406.rc1641578779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275406#discussion_r1641580621
X-GitHub-Login: dani0854
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/tracetest/package.nix b/pkgs/by-name/tr/tracetest/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +    };
> +  };
> +
> +  meta = with lib; {
> +    changelog = "https://github.com/kubeshop/tracetest/releases/tag/v${version}";
> +    description = "Build integration and end-to-end tests in minutes using OpenTelemetry and trace-based testing";
> +    homepage = "https://github.com/kubeshop/tracetest";
> +    license = licenses.mit;

Version 0.15.4 did actually have only MIT license. So I guess the comment above is valid if the package is updated to latest version, which I guess probably is a good idea.
