From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] claude-squad: init at 1.0.10
Date: Mon, 21 Jul 2025 01:45:39 +0000
Message-ID: <424155.rc2218060680@nixpkgs.nixlore.dev>
In-Reply-To: <424155.patch.58e5cb37746e@nixpkgs.nixlore.dev>
References: <424155@nixpkgs.nixlore.dev> <424155.patch.58e5cb37746e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424155#discussion_r2218060680
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/claude-squad/package.nix b/pkgs/by-name/cl/claude-squad/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +    repo = "claude-squad";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-oXjVMcobJ4sLh7m9Zc2EAKAL90FZ/3NkA5byfDXJnSk=";
> +  };
> +
> +  vendorHash = "sha256-BduH6Vu+p5iFe1N5svZRsb9QuFlhf7usBjMsOtRn2nQ=";
> +
> +  # Disable tests that require writable filesystem for git worktrees

`nativeCheckInputs = [ writableTmpDirAsHomeHook ];`?
