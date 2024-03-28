From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peazip: 9.6.0 -> 9.7.1
Date: Thu, 28 Mar 2024 19:09:36 +0000
Message-ID: <299800.rc1543504767@nixpkgs.nixlore.dev>
In-Reply-To: <299800.patch.e7a78e95d400@nixpkgs.nixlore.dev>
References: <299800@nixpkgs.nixlore.dev> <299800.patch.e7a78e95d400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299800#discussion_r1543504767
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/peazip/default.nix b/pkgs/tools/archivers/peazip/default.nix
> @@ -78,6 +87,8 @@ stdenv.mkDerivation rec {
>      install -D res/share/batch/freedesktop_integration/peazip_{add,extract}.png -t "$out/share/icons/hicolor/256x256/actions"
>      install -D res/share/batch/freedesktop_integration/*.desktop -t "$out/share/applications"
>  
> +    cd ..

```suggestion
    popd
```
