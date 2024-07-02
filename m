From: "Icy-Thought" <Icy-Thought@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magnetic-catppuccin-gtk: init at 0-unstable-2024-06-27
Date: Tue, 02 Jul 2024 20:34:00 +0000
Message-ID: <323898.rc1663138731@nixpkgs.nixlore.dev>
In-Reply-To: <323898.rc1663128281@nixpkgs.nixlore.dev>
References: <323898@nixpkgs.nixlore.dev> <323898.rc1663128281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323898#discussion_r1663138731
X-GitHub-Login: Icy-Thought
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/magnetic-catppuccin-gtk/package.nix b/pkgs/by-name/ma/magnetic-catppuccin-gtk/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +      runHook postInstall
> +    '';
> +
> +    meta = with lib; {
> +      description = "GTK Theme with Catppuccin colour scheme";
> +      homepage = "https://github.com/Fausto-Korpsvart/Catppuccin-GTK-Theme";
> +      license = licenses.gpl3Only;
> +      maintainers = with maintainers; [ Icy-Thought ];

And I went through several edits and still managed to somehow miss that one error... Thank you for spotting it! :)
