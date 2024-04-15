From: "the-furry-hubofeverything" <the-furry-hubofeverything@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blender: Switch to fetching source git instead of source tarball
Date: Mon, 15 Apr 2024 07:29:22 +0000
Message-ID: <304116.rc1565298585@nixpkgs.nixlore.dev>
In-Reply-To: <304116.rc1565126617@nixpkgs.nixlore.dev>
References: <304116@nixpkgs.nixlore.dev> <304116.rc1565126617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304116#discussion_r1565298585
X-GitHub-Login: the-furry-hubofeverything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/draco.patch b/pkgs/applications/misc/blender/draco.patch
> @@ -11,16 +11,4 @@
> [...]
> --    blender_root = Path(bpy.app.binary_path).parent
> -+    blender_root = Path(bpy.app.binary_path).parent.parent
> --    python_lib = Path('{v[0]}.{v[1]}/python/lib'.format(v=bpy.app.version))
> -+    python_lib = Path('share/blender/{v[0]}.{v[1]}/python-ext/lib'.format(v=bpy.app.version))
> -     python_version = 'python{v[0]}.{v[1]}'.format(v=sys.version_info)
> - 
> -     path = os.environ.get('BLENDER_EXTERN_DRACO_LIBRARY_PATH')
> +

As I solved the write issue for the addon files, I reverted this change back the unified patch file.
