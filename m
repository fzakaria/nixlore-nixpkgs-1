From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.llm-claude-3: init at v0.4
Date: Wed, 17 Jul 2024 18:08:50 +0000
Message-ID: <327800.rc1681500544@nixpkgs.nixlore.dev>
In-Reply-To: <327800.patch.3b0fd8372b10@nixpkgs.nixlore.dev>
References: <327800@nixpkgs.nixlore.dev> <327800.patch.3b0fd8372b10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327800#discussion_r1681500544
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/llm-claude-3/default.nix b/pkgs/development/python-modules/llm-claude-3/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +  # Test suite requires network access to talk to Claude (duh).
> +  doCheck = false;
> +
> +  pythonImportsCheck = [ "llm_claude_3" ];
> +
> +  passthru = {

Please read how to add `optional-dependencies` in the file I sent you earlier.
