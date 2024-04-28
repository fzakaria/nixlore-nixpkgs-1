From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_miniz:_2.2.0_=E2=86=92_3.0.2?=
Date: Sun, 28 Apr 2024 02:42:02 +0000
Message-ID: <307371.rc1582000625@nixpkgs.nixlore.dev>
In-Reply-To: <307371.patch.768e3b133718@nixpkgs.nixlore.dev>
References: <307371@nixpkgs.nixlore.dev> <307371.patch.768e3b133718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307371#discussion_r1582000625
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/miniz/default.nix b/pkgs/development/libraries/miniz/default.nix
> @@ -1,29 +1,40 @@
> [...]
>    src = fetchFromGitHub {
>      owner = "richgel999";
> -    repo = pname;
> -    rev = version;
> -    sha256 = "sha256-7hc/yNJh4sD5zGQLeHjowbUtV/1mUDQre1tp9yKMSSY=";
> +    repo = finalAttrs.pname;
> +    rev = finalAttrs.version;
> +    sha256 = "sha256-3J0bkr2Yk+MJXilUqOCHsWzuykySv5B1nepmucvA4hg=";

```suggestion
    hash = "sha256-3J0bkr2Yk+MJXilUqOCHsWzuykySv5B1nepmucvA4hg=";
```
