From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] node-core-utils: init at 5.14.1
Date: Fri, 25 Jul 2025 07:36:06 +0000
Message-ID: <400366.rc2230390566@nixpkgs.nixlore.dev>
In-Reply-To: <400366.patch.7b1ad552e154@nixpkgs.nixlore.dev>
References: <400366@nixpkgs.nixlore.dev> <400366.patch.7b1ad552e154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400366#discussion_r2230390566
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/node-core-utils/package.nix b/pkgs/by-name/no/node-core-utils/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  versionCheckProgram = "${placeholder "out"}/bin/git-node";
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    changelog = "https://github.com/${finalAttrs.src.owner}/${finalAttrs.src.repo}/blob/${finalAttrs.src.tag}/CHANGELOG.md";
> +    description = "CLI tools for Node.js Core collaborators";
> +    homepage = "https://github.com/${finalAttrs.src.owner}/${finalAttrs.src.repo}";

No, this is not acceptable, please fully spell it out.
