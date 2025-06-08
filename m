From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msedit: init at 1.2.0
Date: Sun, 08 Jun 2025 12:30:14 +0000
Message-ID: <409075.rc2134673183@nixpkgs.nixlore.dev>
In-Reply-To: <409075.rc2134411507@nixpkgs.nixlore.dev>
References: <409075@nixpkgs.nixlore.dev> <409075.rc2134411507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409075#discussion_r2134673183
X-GitHub-Login: RossSmyth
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

Looks like upstream doesn't support it explicitly, which is mainly to say it is not tested in CI, but it should build and work to some extent (microsoft/edit#72). I'll push something that should fix it I believe later today (I don't know much about Darwin's toolchain so I'm learning as I go).
