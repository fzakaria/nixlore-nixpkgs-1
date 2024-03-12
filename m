From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tana: init at 1.0.15
Date: Tue, 12 Mar 2024 10:49:23 +0000
Message-ID: <292527.rc1521246217@nixpkgs.nixlore.dev>
In-Reply-To: <292527.rc1521237809@nixpkgs.nixlore.dev>
References: <292527@nixpkgs.nixlore.dev> <292527.rc1521237809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292527#discussion_r1521246217
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tana/package.nix b/pkgs/by-name/ta/tana/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +      To complete all, a powerful AI system is integrated to help with most
> +      of the tasks.
> +    '';
> +    homepage = "https://tana.inc";
> +    license = licenses.unfree;
> +    maintainers = [ maintainers.massimogengarelli ];
> +    platforms = platforms.linux;
> +    mainProgram = pname;

Please don't use this. It is nice for DRY but creates a binding that goes too far.

See further information about this here: https://github.com/nix-community/nixpkgs-lint/issues/21
