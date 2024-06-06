From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buffer: init at 0.9.2
Date: Thu, 06 Jun 2024 07:30:13 +0000
Message-ID: <317262.rc1628915695@nixpkgs.nixlore.dev>
In-Reply-To: <317262.patch.b0ed5ce2fc88@nixpkgs.nixlore.dev>
References: <317262@nixpkgs.nixlore.dev> <317262.patch.b0ed5ce2fc88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317262#discussion_r1628915695
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/buffer/package.nix b/pkgs/by-name/bu/buffer/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    )
> +  '';
> +
> +  meta = with lib; {
> +    description = "Minimal editing space for all those things that don't need keeping";
> +    homepage = "https://gitlab.gnome.org/cheywood/buffer";
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [ michaelgrahamevans ];

Looks good for the most part, but please add a mainProgram attribute here
