From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kaminpar: init at 3.5.1
Date: Sat, 05 Apr 2025 21:10:17 +0000
Message-ID: <394871.rc2029971308@nixpkgs.nixlore.dev>
In-Reply-To: <394871.patch.b1b41e622519@nixpkgs.nixlore.dev>
References: <394871@nixpkgs.nixlore.dev> <394871.patch.b1b41e622519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394871#discussion_r2029971308
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kaminpar/package.nix b/pkgs/by-name/ka/kaminpar/package.nix
> @@ -0,0 +1,94 @@
> [...]
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Parallel heuristic solver for the balanced k-way graph partitioning problem";
> +    homepage = "https://github.com/KaHIP/KaMinPar";
> +    changelog = "https://github.com/KaHIP/KaMinPar/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.mit;
> +    sourceProvenance = [ lib.sourceTypes.fromSource ];

```suggestion
```
That's default, see https://nixos.org/manual/nixpkgs/stable/#sec-meta-sourceProvenance.
