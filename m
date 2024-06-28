From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] metadata: init at 0.1.9
Date: Fri, 28 Jun 2024 11:16:51 +0000
Message-ID: <322773.rc1658530645@nixpkgs.nixlore.dev>
In-Reply-To: <322773.patch.179a8e8eba84@nixpkgs.nixlore.dev>
References: <322773@nixpkgs.nixlore.dev> <322773.patch.179a8e8eba84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322773#discussion_r1658530645
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/metadata/package.nix b/pkgs/by-name/me/metadata/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +    stdenv.cc.libc
> +  ];
> +
> +  env.LIBCLANG_PATH = "${libclang.lib}/lib";
> +  env.FFMPEG_DIR = ffmpeg_7.dev;
> +
> +  meta = {
> +    description = "Media file metadata for human consumption";

```suggestion
    description = "Media metadata parser and formatter designed for human consumption, powered by FFmpeg";
```

No need to add `longDescription`.
