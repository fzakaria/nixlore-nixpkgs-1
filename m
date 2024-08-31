From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/foot: misc usability improvements of module
Date: Sat, 31 Aug 2024 14:56:20 +0000
Message-ID: <338636.rc1739743009@nixpkgs.nixlore.dev>
In-Reply-To: <338636.patch.7cbc24f88d86@nixpkgs.nixlore.dev>
References: <338636@nixpkgs.nixlore.dev> <338636.patch.7cbc24f88d86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338636#discussion_r1739743009
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/foot/default.nix b/nixos/modules/programs/foot/default.nix
> @@ -35,24 +35,49 @@ in
> [...]
>        default = { };
> -      description = ''
> -        Configuration for foot terminal emulator. Further information can be found in {command}`man 5 foot.ini`.
>  
> -        Global configuration has to be written under the [main] section.
> +      description = ''
> +        Configuration for foot terminal emulator. Further information can be
> +        found in {manpage}`foot.ini(5)`.

I tried `{manpage}` before I suggested using `{command}`.  Because the manual of foot.ini is not in [manpage-urls.json](https://github.com/NixOS/nixpkgs/blob/master/doc/manpage-urls.json), the rendered result of `{manpage}` is worse.  Here is the [doc] for `{manpage}`.

[doc]: https://github.com/NixOS/nixpkgs/blob/master/doc/README.md#roles
