From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strip-ansi: init at unstable-2024-09-01
Date: Wed, 05 Feb 2025 23:58:38 +0000
Message-ID: <379684.rc1943844039@nixpkgs.nixlore.dev>
In-Reply-To: <379684.patch.d11070b3f69f@nixpkgs.nixlore.dev>
References: <379684@nixpkgs.nixlore.dev> <379684.patch.d11070b3f69f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379684#discussion_r1943844039
X-GitHub-Login: 9999years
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

Sorry, I'm not sure what you want me to do. Do you want me to move the `passthru` attribute before the `meta` attribute in the source code?
