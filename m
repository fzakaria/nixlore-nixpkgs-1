From: "petrzjunior" <petrzjunior@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hl-log-viewer: init at 0.30.3
Date: Sun, 23 Feb 2025 20:19:47 +0000
Message-ID: <375147.rc1966875083@nixpkgs.nixlore.dev>
In-Reply-To: <375147.rc1966865408@nixpkgs.nixlore.dev>
References: <375147@nixpkgs.nixlore.dev> <375147.rc1966865408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375147#discussion_r1966875083
X-GitHub-Login: petrzjunior
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hl/hl-log-viewer/package.nix b/pkgs/by-name/hl/hl-log-viewer/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    description = "JSON and logfmt log converter to human readable representation";
> +    homepage = "https://github.com/pamburus/hl";
> +    changelog = "https://github.com/pamburus/hl/releases/tag/v${version}";
> +    license = lib.licenses.mit;
> +    mainProgram = "hl";
> +    maintainers = with maintainers; [ petrzjunior ];
> +  };
> +}

Fixed, thanks!
