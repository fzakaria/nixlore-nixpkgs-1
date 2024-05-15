From: "thenhnn" <thenhnn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/formats: add generator for PHP config files
Date: Wed, 15 May 2024 06:23:33 +0000
Message-ID: <311299.rc1601009371@nixpkgs.nixlore.dev>
In-Reply-To: <311299.rc1600626092@nixpkgs.nixlore.dev>
References: <311299@nixpkgs.nixlore.dev> <311299.rc1600626092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311299#discussion_r1601009371
X-GitHub-Login: thenhnn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/settings-options.section.md b/nixos/doc/manual/development/settings-options.section.md
> @@ -146,6 +146,27 @@ have a predefined type and string generator already declared under
>      :   Outputs the given attribute set as an Elixir map, instead of the
>          default Elixir keyword list
>  
> +`pkgs.formats.php { finalVariable }`

Something like `[]{#pkgs-formats-php} { finalVariable }`?
