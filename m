From: "Enter-tainer" <Enter-tainer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typstyle: init at 0.11.5
Date: Fri, 29 Mar 2024 09:17:16 +0000
Message-ID: <299932.rc1544273014@nixpkgs.nixlore.dev>
In-Reply-To: <299932.rc1544270462@nixpkgs.nixlore.dev>
References: <299932@nixpkgs.nixlore.dev> <299932.rc1544270462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299932#discussion_r1544273014
X-GitHub-Login: Enter-tainer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typstyle/package.nix b/pkgs/by-name/ty/typstyle/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +  ];
> +
> +  buildInputs = [
> +    libgit2
> +    openssl

other part looks good to me. typstyle is a typical rust cli tool and doesnt have complex build logic👍
