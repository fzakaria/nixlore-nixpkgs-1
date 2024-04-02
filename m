From: "Vasissualiyp" <Vasissualiyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pybibget: init at 0.1.0
Date: Tue, 02 Apr 2024 15:33:14 +0000
Message-ID: <300039.rc1548119867@nixpkgs.nixlore.dev>
In-Reply-To: <300039.rc1546327052@nixpkgs.nixlore.dev>
References: <300039@nixpkgs.nixlore.dev> <300039.rc1546327052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300039#discussion_r1548119867
X-GitHub-Login: Vasissualiyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pybibget/default.nix b/pkgs/development/python-modules/pybibget/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +, numpy
> +, networkx
> +, pytestCheckHook
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pybibget";
> +  version = "0.1.0";

Properly formatted commit messages and added pyproject as requested
