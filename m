From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [RFC 140 2a] `pkgs/by-name`: Enforce for new packages
Date: Wed, 10 Jan 2024 18:32:54 +0000
Message-ID: <275539.rc1447776820@nixpkgs.nixlore.dev>
In-Reply-To: <275539.rc1444827786@nixpkgs.nixlore.dev>
References: <275539@nixpkgs.nixlore.dev> <275539.rc1444827786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275539#discussion_r1447776820
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/README.md b/pkgs/by-name/README.md
> @@ -1,9 +1,9 @@
> [...]
>  The structure of this directory maps almost directly to top-level package attributes.
> -This is the recommended way to add new top-level packages to Nixpkgs [when possible](#limitations).
> +This is how new top-level packages have to be added to Nixpkgs [when possible](#limitations).
>  
> -Packages found in the named-based structure do not need to be explicitly added to the
> +Packages found in the name-based structure must not be added to the
>  `top-level/all-packages.nix` file unless they require overriding the default value
>  of an implicit attribute (see below).

I changed the wording a little bit, but this is essentially applied now :)
