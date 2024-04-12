From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add the conda package manager
Date: Fri, 12 Apr 2024 13:23:00 +0000
Message-ID: <296461.rc1562546534@nixpkgs.nixlore.dev>
In-Reply-To: <296461.rc1562288132@nixpkgs.nixlore.dev>
References: <296461@nixpkgs.nixlore.dev> <296461.rc1562288132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296461#discussion_r1562546534
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/conda/default.nix b/pkgs/development/python-modules/conda/default.nix
> @@ -1,38 +1,83 @@
> [...]
>  }:
> -
> -# Note: this installs conda as a library. The application cannot be used.
> -# This is likely therefore NOT what you're looking for.
> -
> +let
> +  inherit (lib) optionals;
> +in

I don't mind it either way. Does this make enough difference to warrant a change request?
