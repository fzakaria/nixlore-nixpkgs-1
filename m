From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] key-rack: init at 0.4.0
Date: Thu, 11 Jul 2024 16:52:15 +0000
Message-ID: <321743.rc1674354264@nixpkgs.nixlore.dev>
In-Reply-To: <321743.rc1673876725@nixpkgs.nixlore.dev>
References: <321743@nixpkgs.nixlore.dev> <321743.rc1673876725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321743#discussion_r1674354264
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/key-rack/package.nix b/pkgs/by-name/ke/key-rack/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +  };
> +
> +  meta = {
> +    description = "View and edit your apps’ keys";
> +    homepage = "https://gitlab.gnome.org/sophie-h/key-rack";
> +    license = lib.licenses.gpl3Plus;
> +    maintainers = with lib.maintainers; [ getchoo ];
> +    mainProgram = "key-rack";

...for once i thought one of these gnome apps might work on darwin :(
thanks though!
