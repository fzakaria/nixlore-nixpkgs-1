From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] better-control: init at 6.11.6
Date: Sun, 18 May 2025 15:18:24 +0000
Message-ID: <408413.rc2094553158@nixpkgs.nixlore.dev>
In-Reply-To: <408413.patch.c399ae314493@nixpkgs.nixlore.dev>
References: <408413@nixpkgs.nixlore.dev> <408413.patch.c399ae314493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408413#discussion_r2094553158
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/better-control/package.nix b/pkgs/by-name/be/better-control/package.nix
> @@ -0,0 +1,103 @@
> [...]
> +  '';
> +
> +  # Project has no tests
> +  doCheck = false;
> +
> +  postFixup = ''
> +    wrapPythonProgramsIn "$out/share/better-control" "$out $pythonPath"
> +  '';

Double wrapping? Check `ls -a ./result/bin`
