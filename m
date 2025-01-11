From: "Erethon" <Erethon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.llm-claude-3: init at 0.10
Date: Sat, 11 Jan 2025 07:27:31 +0000
Message-ID: <372713.rc1911923009@nixpkgs.nixlore.dev>
In-Reply-To: <372713.patch.35b1a913cf30@nixpkgs.nixlore.dev>
References: <372713@nixpkgs.nixlore.dev> <372713.patch.35b1a913cf30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372713#discussion_r1911923009
X-GitHub-Login: Erethon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/llm-claude-3/default.nix b/pkgs/development/python-modules/llm-claude-3/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  lib,
> +  buildPythonPackage,
> +  fetchFromGitHub,
> +  setuptools,
> +  llm,
> +  anthropic,
> +  pytestCheckHook,
> +  pytest,

I believe this `pytest` is redundant since you already specify `pytestCheckHook`.
