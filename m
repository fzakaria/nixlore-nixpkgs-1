From: "eduarrrd" <eduarrrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam_mountns: init at 0.1.1
Date: Sun, 01 Jun 2025 09:29:13 +0000
Message-ID: <412779.rc2118937399@nixpkgs.nixlore.dev>
In-Reply-To: <412779.rc2118395610@nixpkgs.nixlore.dev>
References: <412779@nixpkgs.nixlore.dev> <412779.rc2118395610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412779#discussion_r2118937399
X-GitHub-Login: eduarrrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pam_mountns/package.nix b/pkgs/by-name/pa/pam_mountns/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  meta = {
> +    description = "PAM module to unconditionally create a mount namespace.";
> +    homepage = "https://github.com/eduarrrd/pam_mountns/";
> +    license = lib.licenses.agpl3Only;
> +    platforms = lib.platforms.linux;
> +    maintainers = with lib.maintainers; [ eduarrrd ];
> +  };
> +}

Done.
