From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] aclpubcheck: init at 0.1-unstable-2026-09-11
Date: Tue, 01 Jul 2025 21:53:47 +0000
Message-ID: <421305.rc2178602688@nixpkgs.nixlore.dev>
In-Reply-To: <421305.rc2175683444@nixpkgs.nixlore.dev>
References: <421305@nixpkgs.nixlore.dev> <421305.rc2175683444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421305#discussion_r2178602688
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/aclpubcheck/package.nix b/pkgs/by-name/ac/aclpubcheck/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Tool for checking ACL paper submissions";
> +    homepage = "https://github.com/acl-org/aclpubcheck";
> +    license = with licenses; [ mit ];
> +    mainProgram = "aclpubcheck";
> +    maintainers = with maintainers; [ Luflosi ];
> +  };

Good suggestion.
