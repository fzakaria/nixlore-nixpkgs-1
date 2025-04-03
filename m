From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs/wrapper.nix: link included executables by their resolved paths
Date: Thu, 03 Apr 2025 09:25:55 +0000
Message-ID: <395705.rc2026575699@nixpkgs.nixlore.dev>
In-Reply-To: <395705.rc2026535436@nixpkgs.nixlore.dev>
References: <395705@nixpkgs.nixlore.dev> <395705.rc2026535436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395705#discussion_r2026575699
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/build-support/wrapper.nix b/pkgs/applications/editors/emacs/build-support/wrapper.nix
> @@ -127,7 +127,14 @@ runCommand (lib.appendToName "with-packages" emacs).name
>  
>              # Add the path to the search path list, but only if it exists

Defo won't drop, it still checks whether the given dir exists. I'll add an extra comment
