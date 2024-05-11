From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nwjs-ffmpeg-prebuilt: init at 0.89.0
Date: Sat, 11 May 2024 20:51:29 +0000
Message-ID: <310810.rc1597506010@nixpkgs.nixlore.dev>
In-Reply-To: <310810@nixpkgs.nixlore.dev>
References: <310810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310810#discussion_r1597506010
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/nwjs-ffmpeg-prebuilt/default.nix b/pkgs/development/tools/nwjs-ffmpeg-prebuilt/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +stdenv.mkDerivation {
> +  pname = "nwjs-ffmpeg-prebuilt";
> +  inherit version;
> +
> +  src =
> +    let
> +      hashes = {
> +        "x64" = "0ala43qhg0zi662d3yahbcxrnpx9439jlqwdsi58ck5p36ih9mp0";

```suggestion
        "x64" = "sha256-4NYEoxm3TIZK1I1jKtMgqV+bO1tQ+dGEMfGDB/Egiio=";
```
