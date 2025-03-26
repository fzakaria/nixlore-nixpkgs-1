From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darwin.dtrace: init at 411
Date: Wed, 26 Mar 2025 17:31:06 +0000
Message-ID: <392918.rc2014670302@nixpkgs.nixlore.dev>
In-Reply-To: <392918.patch.299a74fa8c18@nixpkgs.nixlore.dev>
References: <392918@nixpkgs.nixlore.dev> <392918.patch.299a74fa8c18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392918#discussion_r2014670302
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/dtrace/package.nix b/pkgs/os-specific/darwin/apple-source-releases/dtrace/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  meta = {
> +    description = "dtrace dynamic tracer";
> +    longDescription = ''
> +      The dtrace dynamic tracer. This packaging is just present for generating
> +      stubs; there is no guarantee it actually works for tracing, use the
> +      system version for that.
> +    '';
> +    maintainers = lib.teams.lix.members;

No objection to co‐maintaining this, but would prefer `lib.teams.darwin.members` be left in as well as the listed codeowners of the whole subtree.
