From: "dani0854" <dani0854@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracetest: init at 0.15.3
Date: Sat, 15 Jun 2024 23:31:46 +0000
Message-ID: <275406.rc1641578779@nixpkgs.nixlore.dev>
In-Reply-To: <275406.patch.4b8e60f1dd84@nixpkgs.nixlore.dev>
References: <275406@nixpkgs.nixlore.dev> <275406.patch.4b8e60f1dd84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275406#discussion_r1641578779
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

The project is dual licensed under MIT and some custom license (TCL)

I have searched their repository, and it seems that `/agent` and `/cli/cloud` code is licensed under TCL. While `/agent` is not built here, looks like `/cli/cloud` does get build as a part of `cli` binary.
