From: "m1dugh" <m1dugh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_18: 18.20.4 -> 18.20.5
Date: Tue, 12 Nov 2024 21:58:49 +0000
Message-ID: <355530.rc1838826615@nixpkgs.nixlore.dev>
In-Reply-To: <355530.patch.cc397b29a3d9@nixpkgs.nixlore.dev>
References: <355530@nixpkgs.nixlore.dev> <355530.patch.cc397b29a3d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355530#discussion_r1838826615
X-GitHub-Login: m1dugh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/v18.nix b/pkgs/development/web/nodejs/v18.nix
> @@ -23,8 +23,8 @@ let
>  in
>  buildNodejs {
>    inherit enableNpm;
> -  version = "18.20.4";
> -  sha256 = "sha256-p2x+oblq62ljoViAYmDICUtiRNZKaWUp0CBUe5qVyio=";
> +  version = "18.20.5";
> +  sha256 = "76037b9bad0ab9396349282dbfcec1b872ff7bd8c8d698853bebd982940858bf";

By convention, it should use the `SRI` format for the hash
```
$ nix-hash --to-sri --type sha256 "76037b9bad0ab9396349282dbfcec1b872ff7bd8c8d698853bebd982940858bf"
sha256-dgN7m60KuTljSSgtv87BuHL/e9jI1piFO+vZgpQIWL8=
```

```suggestion
  version = "18.20.5";
  sha256 = "sha256-dgN7m60KuTljSSgtv87BuHL/e9jI1piFO+vZgpQIWL8=";
```
