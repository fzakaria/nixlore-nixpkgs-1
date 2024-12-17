From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.markitdown: init at 0-unstable-2024-12-18
Date: Tue, 17 Dec 2024 01:01:22 +0000
Message-ID: <365681.rc1887761688@nixpkgs.nixlore.dev>
In-Reply-To: <365681.patch.8caab63f6ab8@nixpkgs.nixlore.dev>
References: <365681@nixpkgs.nixlore.dev> <365681.patch.8caab63f6ab8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365681#discussion_r1887761688
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/markitdown/default.nix b/pkgs/development/python-modules/markitdown/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  disabledTests = [
> +    # Require network access
> +    "test_markitdown_remote"
> +  ];
> +

`passthru.updateScripts = unstableGitUpdater { }`
