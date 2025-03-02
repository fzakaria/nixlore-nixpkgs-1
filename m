From: "josh" <josh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llm-jq: init at 0.1.1
Date: Sun, 02 Mar 2025 18:11:39 +0000
Message-ID: <386438.rc1976684875@nixpkgs.nixlore.dev>
In-Reply-To: <386438.rc1976682916@nixpkgs.nixlore.dev>
References: <386438@nixpkgs.nixlore.dev> <386438.rc1976682916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386438#discussion_r1976684875
X-GitHub-Login: josh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/llm-jq/default.nix b/pkgs/development/python-modules/llm-jq/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    repo = "llm-jq";
> +    tag = version;
> +    hash = "sha256-Mf/tbB9+UdmSRpulqv5Wagr8wjDcRrNs2741DNQZhO4=";
> +  };
> +
> +  build-system = [
> +    setuptools
> +    llm

FWIW this package's own `python312Packages.llm-jq.passthru.tests.llm-plugin` seems to pass with either `llm` in `build-system` or `dependencies`. Let me know where things come down, and I'll move it wherever.
