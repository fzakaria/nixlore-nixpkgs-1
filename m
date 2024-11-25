From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vtk: switch to new sdk pattern on darwin
Date: Mon, 25 Nov 2024 20:56:56 +0000
Message-ID: <358790.rc1857336480@nixpkgs.nixlore.dev>
In-Reply-To: <358790.rc1855954407@nixpkgs.nixlore.dev>
References: <358790@nixpkgs.nixlore.dev> <358790.rc1855954407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358790#discussion_r1857336480
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vtk/generic.nix b/pkgs/development/libraries/vtk/generic.nix
> @@ -94,7 +78,6 @@ in stdenv.mkDerivation {
>    ] ++ optionals enableQt [
>      "-DVTK_GROUP_ENABLE_Qt:STRING=YES"
>    ]
> -    ++ optionals stdenv.hostPlatform.isDarwin [ "-DOPENGL_INCLUDE_DIR=${OpenGL}/Library/Frameworks" ]

```
-- Found OpenGL: /nix/store/amdympl4rz7kj93j82cva60v8007n4nv-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/OpenGL.framework  found components: OpenGL
```
