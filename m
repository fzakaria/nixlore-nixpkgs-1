From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mouse_m908: init at 3.4
Date: Wed, 10 Jul 2024 13:58:33 +0000
Message-ID: <326060.rc1672325987@nixpkgs.nixlore.dev>
In-Reply-To: <326060@nixpkgs.nixlore.dev>
References: <326060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326060#discussion_r1672325987
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/mouse_m908/default.nix b/pkgs/os-specific/linux/mouse_m908/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    sha256 = "sha256-sCAvjNpJYkp4G0KkDJtHOBR1vc80DZJtWR2W9gakkzQ=";
> +  };
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/dokutan/mouse_m908";
> +    description = "Control various Redragon gaming mice from Linux, BSD and Haiku";
> +    mainProgram = "mouse_m908";
> +    license = with licenses; [ gpl3Only ];

```suggestion
    license = lib.licenses.gpl3Plus;
```

https://github.com/dokutan/mouse_m908/blob/a93f2b81311a5d84ab27f80946cf82eae1e55ef9/CMakeLists.txt#L3
