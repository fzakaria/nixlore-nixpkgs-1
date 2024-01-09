From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [RFC 140 2a] `pkgs/by-name`: Enforce for new packages
Date: Tue, 09 Jan 2024 22:04:59 +0000
Message-ID: <275539.rc1446668373@nixpkgs.nixlore.dev>
In-Reply-To: <275539.patch.57afdc545bdc@nixpkgs.nixlore.dev>
References: <275539@nixpkgs.nixlore.dev> <275539.patch.57afdc545bdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275539#discussion_r1446668373
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/README.md b/pkgs/by-name/README.md
> @@ -1,9 +1,9 @@
>  # Name-based package directories
>  
>  The structure of this directory maps almost directly to top-level package attributes.
> -This is the recommended way to add new top-level packages to Nixpkgs [when possible](#limitations).
> +This is how new top-level packages have to be added to Nixpkgs [when possible](#limitations).

Add new top-level packages to Nixpkgs using this mechanism [whenever possible](#limitations).
