From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] add withMailUtils option for Emacs
Date: Sat, 24 Feb 2024 10:38:14 +0000
Message-ID: <291017.rc1501395629@nixpkgs.nixlore.dev>
In-Reply-To: <291017@nixpkgs.nixlore.dev>
References: <291017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291017#discussion_r1501395629
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
> @@ -74,6 +75,7 @@
>  , withGlibNetworking ? withPgtk || withGTK3 || (withX && withXwidgets)
>  , withGpm ? stdenv.isLinux
>  , withImageMagick ? lib.versionOlder version "27" && (withX || withNS)
> +, withMailUtils ? false

```suggestion
, withMailUtils ? true
```
