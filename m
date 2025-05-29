From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] render50: init at 9.2.7
Date: Thu, 29 May 2025 17:05:27 +0000
Message-ID: <411292.rc2114384892@nixpkgs.nixlore.dev>
In-Reply-To: <411292.rc2114362053@nixpkgs.nixlore.dev>
References: <411292@nixpkgs.nixlore.dev> <411292.rc2114362053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411292#discussion_r2114384892
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/render50/package.nix b/pkgs/by-name/re/render50/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +    pypdf
> +    requests
> +    six
> +    termcolor
> +    weasyprint
> +  ];
> +
> +  nativeCheckInputs = [ versionCheckHook ];

No, I'll add a comment.
