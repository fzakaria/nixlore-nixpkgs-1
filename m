From: "massix" <massix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tana: init at 1.0.15
Date: Tue, 12 Mar 2024 12:45:14 +0000
Message-ID: <292527.rc1521401944@nixpkgs.nixlore.dev>
In-Reply-To: <292527.rc1521237809@nixpkgs.nixlore.dev>
References: <292527@nixpkgs.nixlore.dev> <292527.rc1521237809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292527#discussion_r1521401944
X-GitHub-Login: massix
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

I thought it was only true for the `src` attribute, since changing the `pname` should not change the `src`, but I guess it makes sense to hardcode the mainProgram too.

Thanks for pointing that out!
