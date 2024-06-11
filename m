From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] code-oss: init at 1.89.1
Date: Tue, 11 Jun 2024 16:12:00 +0000
Message-ID: <318673.rc1635153261@nixpkgs.nixlore.dev>
In-Reply-To: <318673.patch.d768641de387@nixpkgs.nixlore.dev>
References: <318673@nixpkgs.nixlore.dev> <318673.patch.d768641de387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318673#discussion_r1635153261
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/vscode-oss.nix b/pkgs/applications/editors/vscode/vscode-oss.nix
> @@ -0,0 +1,331 @@
> [...]
> +            --ignore-platform                                                  \
> +            --ignore-engines                                                   \
> +            --no-progress                                                      \
> +            --non-interactive
> +      '';
> +
> +      outputHashMode = "recursive";
> +      outputHashAlgo = "sha256";

This is redundant with outputHash
