From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] astro-language-server: init at 2.10.0
Date: Wed, 08 May 2024 02:30:42 +0000
Message-ID: <309100.rc1593304284@nixpkgs.nixlore.dev>
In-Reply-To: <309100.rc1593144162@nixpkgs.nixlore.dev>
References: <309100@nixpkgs.nixlore.dev> <309100.rc1593144162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309100#discussion_r1593304284
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/astro-language-server/package.nix b/pkgs/by-name/as/astro-language-server/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "The Astro language server";
> +    homepage = "https://github.com/withastro/language-tools";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [pyrox0];
> +  };

Both of these done
