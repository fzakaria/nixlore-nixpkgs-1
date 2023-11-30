From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] added rofi-blocks package
Date: Thu, 30 Nov 2023 20:03:31 +0000
Message-ID: <269086.rc1411202932@nixpkgs.nixlore.dev>
In-Reply-To: <269086.patch.ba139707c9be@nixpkgs.nixlore.dev>
References: <269086@nixpkgs.nixlore.dev> <269086.patch.ba139707c9be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269086#discussion_r1411202932
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rofi-blocks/default.nix b/pkgs/applications/misc/rofi-blocks/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    rofi-unwrapped
> +    json-glib
> +  ];
> +
> +  meta = with lib; {
> +    description = "Rofi modi that allows controlling rofi content through communication with an external program";
> +    homepage = "https://github.com/OmarCastro/rofi-blocks";
> +    license = licenses.gpl3;

```suggestion
    license = licenses.gpl3Plus;
```
