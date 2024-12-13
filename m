From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.llm-gguf: init at 0.2
Date: Fri, 13 Dec 2024 14:56:22 +0000
Message-ID: <364926.rc1884059716@nixpkgs.nixlore.dev>
In-Reply-To: <364926.patch.1780cbb35167@nixpkgs.nixlore.dev>
References: <364926@nixpkgs.nixlore.dev> <364926.patch.1780cbb35167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364926#discussion_r1884059716
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/llm-gguf/default.nix b/pkgs/development/python-modules/llm-gguf/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  pname = "llm-gguf";
> +  version = "0.2";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "simonw";
> +    repo = "llm-gguf";
> +    tag = version;

that new tag argument is so handy 🥰
