From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strip-ansi: init at unstable-2024-09-01
Date: Thu, 06 Feb 2025 00:40:34 +0000
Message-ID: <379684.rc1943871400@nixpkgs.nixlore.dev>
In-Reply-To: <379684.rc1943844039@nixpkgs.nixlore.dev>
References: <379684@nixpkgs.nixlore.dev> <379684.rc1943844039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379684#discussion_r1943871400
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/strip-ansi/package.nix b/pkgs/by-name/st/strip-ansi/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    homepage = "https://github.com/KSXGitHub/strip-ansi-cli";
> +    description = "Strip ANSI escape sequences from text";
> +    license = [ lib.licenses.mit ];
> +    maintainers = [ lib.maintainers._9999years ];
> +    mainProgram = "strip-ansi";
> +  };
> +
> +  passthru.updateScript = nix-update-script { };

i suspect this is `nixpkgs-hammering` but i continue to hold the view that any non functional style comments not in a style guide and not enforced by CI should be summarily dismissed until such a time as they are either in a document or enforced by CI. any attempts to ensure these otherwise are futile and annoy contributors.
