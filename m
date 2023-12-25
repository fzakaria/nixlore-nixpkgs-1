From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qmake2cmake: 1.0.5 -> 1.0.6
Date: Mon, 25 Dec 2023 13:03:29 +0000
Message-ID: <276679.rc1436086085@nixpkgs.nixlore.dev>
In-Reply-To: <276679.rc1436084848@nixpkgs.nixlore.dev>
References: <276679@nixpkgs.nixlore.dev> <276679.rc1436084848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276679#discussion_r1436086085
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/qmake2cmake/default.nix b/pkgs/tools/misc/qmake2cmake/default.nix
> @@ -9,14 +9,15 @@
> [...]
> +  version = "1.0.6";
>  
>    src = fetchgit {
>      url = "https://codereview.qt-project.org/qt/qmake2cmake";
> -    rev = "v${version}";
> -    hash = "sha256-6a1CIzHj9kmNgWN6QPNNUbiugkyfSrrIb7Fbz0ocr6o=";
> +    # untagged release
> +    rev = "bc52a664a5ac794000ce2bd61714cc69f7f54720";

They use Gerrit code review, but I didn't find a way to contact the devs for non-code changes, so I sent an email.
