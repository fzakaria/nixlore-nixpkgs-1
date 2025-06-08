From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msedit: init at 1.2.0
Date: Sun, 08 Jun 2025 11:58:36 +0000
Message-ID: <409075.rc2134656222@nixpkgs.nixlore.dev>
In-Reply-To: <409075.rc2134411507@nixpkgs.nixlore.dev>
References: <409075@nixpkgs.nixlore.dev> <409075.rc2134411507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409075#discussion_r2134656222
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/microsoft-edit/package.nix b/pkgs/by-name/mi/microsoft-edit/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +      unfamiliar with terminals can easily use.
> +    '';
> +    mainProgram = "edit";
> +    homepage = "https://github.com/microsoft/edit";
> +    changelog = "https://github.com/microsoft/edit/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ RossSmyth ];
> +  };

I don't have access to darwin to test, but if it doesn't work on darwin, we should set `meta.badPlatforms` instead, unless upstream itself doesn't support darwin
