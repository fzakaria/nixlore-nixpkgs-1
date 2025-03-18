From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/0]_psi-plus:_1.5.1653_=E2=86=92_1.5.2072?=
Date: Tue, 18 Mar 2025 03:14:07 +0000
Message-ID: <390708.rc2000103609@nixpkgs.nixlore.dev>
In-Reply-To: <390708.rc1999169373@nixpkgs.nixlore.dev>
References: <390708@nixpkgs.nixlore.dev> <390708.rc1999169373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390708#discussion_r2000103609
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/psi-plus/default.nix b/pkgs/applications/networking/instant-messengers/psi-plus/default.nix
> @@ -19,46 +19,38 @@
> [...]
>  }:
> -
>  assert builtins.elem (lib.toLower chatType) [
>    "basic" # Basic implementation, no web stuff involved
>    "webkit" # Legacy one, based on WebKit (see https://wiki.qt.io/Qt_WebKit)
>    "webengine" # QtWebEngine (see https://wiki.qt.io/QtWebEngine)
>  ];
> -

Some of them are to help readability
