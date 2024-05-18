From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dreamchess: init at 0.3.0
Date: Sat, 18 May 2024 11:15:06 +0000
Message-ID: <311736.rc1605762944@nixpkgs.nixlore.dev>
In-Reply-To: <311736.patch.5cfeab887c3e@nixpkgs.nixlore.dev>
References: <311736@nixpkgs.nixlore.dev> <311736.patch.5cfeab887c3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311736#discussion_r1605762944
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/dreamchess/package.nix b/pkgs/by-name/dr/dreamchess/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    (lib.cmakeFeature "OpenGL_GL_PREFERENCE" "GLVND")
> +    (lib.cmakeFeature "CMAKE_INSTALL_DATAROOTDIR" "${placeholder "out"}/share")
> +  ];
> +
> +  meta = {
> +    homepage = "https://github.com/dreamchess/dreamchess";
> +    description = "DreamChess - OpenGL Chess Game";
> +    license = lib.licenses.gpl3;

```suggestion
    license = lib.licenses.gpl3Only;
```

https://github.com/dreamchess/dreamchess/blob/12c45028a8a57d4ef751fbad25f6434646096701/README.md?plain=1#L17
