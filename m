From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switcheroo: init at 2.0.1
Date: Fri, 19 Jan 2024 22:07:19 +0000
Message-ID: <282067.rc1459865328@nixpkgs.nixlore.dev>
In-Reply-To: <282067.patch.7d0fd7c12a20@nixpkgs.nixlore.dev>
References: <282067@nixpkgs.nixlore.dev> <282067.patch.7d0fd7c12a20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282067#discussion_r1459865328
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/switcheroo/package.nix b/pkgs/by-name/sw/switcheroo/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    libadwaita
> +  ];
> +
> +  meta = with lib; {
> +    changelog = "https://gitlab.com/adhami3310/Switcheroo/-/releases/v${finalAttrs.version}";
> +    description = "Convert and manipulate images";
> +    homepage = "https://gitlab.com/adhami3310/Switcheroo";
> +    license = licenses.gpl3Plus;

The project seems to be licensed under the other kind of GPL3: https://gitlab.com/adhami3310/Switcheroo/-/blob/main/COPYING

```suggestion
    license = licenses.gpl3Only;
```
