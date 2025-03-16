From: "dadada" <dadada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-cpp: init at 0.23.4
Date: Sun, 16 Mar 2025 18:17:25 +0000
Message-ID: <387939.rc1997676553@nixpkgs.nixlore.dev>
In-Reply-To: <387939.rc1989311307@nixpkgs.nixlore.dev>
References: <387939@nixpkgs.nixlore.dev> <387939.rc1989311307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387939#discussion_r1997676553
X-GitHub-Login: dadada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tree-sitter-cpp/default.nix b/pkgs/development/python-modules/tree-sitter-cpp/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  buildPythonPackage,
> +  fetchFromGitHub,
> +  setuptools,
> +  tree-sitter,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "tree-sitter-python";

copy-paste problem
