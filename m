From: "fccapria" <fccapria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sandbar: init at v0.1
Date: Thu, 18 Apr 2024 14:49:01 +0000
Message-ID: <304029.rc1570914690@nixpkgs.nixlore.dev>
In-Reply-To: <304029.rc1568433783@nixpkgs.nixlore.dev>
References: <304029@nixpkgs.nixlore.dev> <304029.rc1568433783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304029#discussion_r1570914690
X-GitHub-Login: fccapria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/sandbar/default.nix b/pkgs/applications/misc/sandbar/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    wayland
> +  ];
> +  buildInputs = [ wayland pixman fcft ];
> +  installPhase = ''
> +               mkdir -p $out/bin
> +               cp sandbar $out/bin
> +  '';
> +

Thank you for the suggestion!
