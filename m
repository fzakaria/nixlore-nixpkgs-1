From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.matplotlib: remove unused dependencies
Date: Wed, 09 Apr 2025 03:09:38 +0000
Message-ID: <397240.rc2034368054@nixpkgs.nixlore.dev>
In-Reply-To: <397240.rc2034331556@nixpkgs.nixlore.dev>
References: <397240@nixpkgs.nixlore.dev> <397240.rc2034331556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397240#discussion_r2034368054
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/matplotlib/default.nix b/pkgs/development/python-modules/matplotlib/default.nix
> @@ -53,14 +53,8 @@
>    # Tk
>    # Darwin has its own "MacOSX" backend, PyPy has tkagg backend and does not support tkinter
>    enableTk ? (!stdenv.hostPlatform.isDarwin && !isPyPy),

I can remove it but just wanted to keep the diff minimal. The tkinter dependency is still added optionally.
