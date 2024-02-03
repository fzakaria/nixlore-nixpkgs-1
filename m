From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wpgtk: add `meta.mainProgram = wpg`
Date: Sat, 03 Feb 2024 19:58:33 +0000
Message-ID: <286121.rc1477120053@nixpkgs.nixlore.dev>
In-Reply-To: <286121.patch.4ce463514575@nixpkgs.nixlore.dev>
References: <286121@nixpkgs.nixlore.dev> <286121.patch.4ce463514575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286121#discussion_r1477120053
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/wpgtk/default.nix b/pkgs/tools/X11/wpgtk/default.nix
> @@ -50,5 +50,6 @@ python3Packages.buildPythonApplication rec {
>      license = licenses.gpl2Only;
>      platforms = platforms.linux;
>      maintainers = [ maintainers.melkor333 maintainers.cafkafk ];

Perhaps change this while you're at it? :)
```suggestion
    maintainers = with maintainers; [ melkor333 cafkafk ];
```
