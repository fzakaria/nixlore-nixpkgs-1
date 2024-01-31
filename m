From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] celeste64: add package
Date: Wed, 31 Jan 2024 08:36:52 +0000
Message-ID: <285232.rc1472472493@nixpkgs.nixlore.dev>
In-Reply-To: <285232.rc1472469734@nixpkgs.nixlore.dev>
References: <285232@nixpkgs.nixlore.dev> <285232.rc1472469734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285232#discussion_r1472472493
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/celeste64/package.nix b/pkgs/by-name/ce/celeste64/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +    # Note that the celeste64 part of the directory below
> +    # is dependent on how pname is set
> +    postFixup = ''
> +      cp -r $src/Content $out/lib/celeste64/
> +    '';
> +
> +    meta = {
> +      license = with lib.licenses; [ unfree mit ];

Here is the MIT license notice: https://github.com/ExOK/Celeste64/blob/main/Source/License.txt
