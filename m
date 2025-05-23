From: "ryota2357" <ryota2357@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pymupdf4llm: init at 0.0.17
Date: Fri, 23 May 2025 15:42:20 +0000
Message-ID: <409244.rc2104865235@nixpkgs.nixlore.dev>
In-Reply-To: <409244.rc2104811524@nixpkgs.nixlore.dev>
References: <409244@nixpkgs.nixlore.dev> <409244.rc2104811524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409244#discussion_r2104865235
X-GitHub-Login: ryota2357
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymupdf4llm/default.nix b/pkgs/development/python-modules/pymupdf4llm/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  sourceRoot = "${src.name}/pymupdf4llm";
> +
> +  build-system = [ setuptools ];
> +
> +  dependencies = [ pymupdf ];
> +
> +  checkPhase = ''
> +    python3 - <<'EOF'

I'm sorry, I missed the manual. fixed.
