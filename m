From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs.pkgs.consult-gh: modernize according to new melpaBuild
Date: Fri, 12 Jul 2024 01:23:53 +0000
Message-ID: <326235.rc1674936005@nixpkgs.nixlore.dev>
In-Reply-To: <326235.rc1673379127@nixpkgs.nixlore.dev>
References: <326235@nixpkgs.nixlore.dev> <326235.rc1673379127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326235#discussion_r1674936005
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/consult-gh/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/consult-gh/default.nix
> @@ -1,46 +1,33 @@
> [...]
>      hash = "sha256-BZloG5RuQzC2RwCfvqPPhGcbsCabQWBnRHdU62rwNdo=";
>    };
>  
>    packageRequires = [
>      consult
>      embark
>      forge
> -    gh

Done
