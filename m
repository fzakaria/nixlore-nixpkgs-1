From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sandbar: init at v0.1
Date: Wed, 17 Apr 2024 08:25:29 +0000
Message-ID: <304029.rc1568433783@nixpkgs.nixlore.dev>
In-Reply-To: <304029@nixpkgs.nixlore.dev>
References: <304029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304029#discussion_r1568433783
X-GitHub-Login: sikmir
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

```suggestion

  makeFlags = [ "PREFIX=$(out)" ];
```
