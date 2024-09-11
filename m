From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] gepetto-viewer: init at 5.1.0
Date: Wed, 11 Sep 2024 15:41:53 +0000
Message-ID: <324018.rc1755005265@nixpkgs.nixlore.dev>
In-Reply-To: <324018.rc1752176713@nixpkgs.nixlore.dev>
References: <324018@nixpkgs.nixlore.dev> <324018.rc1752176713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324018#discussion_r1755005265
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/osgqt/package.nix b/pkgs/development/libraries/osgqt/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +    "-DOpenGL_GL_PREFERENCE=GLVND"
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace CMakeLists.txt --replace \
> +      "FIND_PACKAGE(Qt5Widgets REQUIRED)" \
> +      "FIND_PACKAGE(Qt5Widgets REQUIRED)
> +       FIND_PACKAGE(Qt5OpenGL REQUIRED)"

good catch, thanks
