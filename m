From: "linuxissuper" <linuxissuper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chicago95-gtk-theme: init at 3.0.1
Date: Sat, 21 Jun 2025 13:27:23 +0000
Message-ID: <418440.rc2160038574@nixpkgs.nixlore.dev>
In-Reply-To: <418440.rc2159303960@nixpkgs.nixlore.dev>
References: <418440@nixpkgs.nixlore.dev> <418440.rc2159303960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418440#discussion_r2160038574
X-GitHub-Login: linuxissuper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chicago95-gtk-theme/package.nix b/pkgs/by-name/ch/chicago95-gtk-theme/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "A rendition of everyone's favorite 1995 Microsoft operating system for Linux";
> +    homepage = "https://github.com/grassmunk/Chicago95";
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [ linuxissuper ];

I've added your id :)
