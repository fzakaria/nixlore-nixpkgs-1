From: "paperdigits" <paperdigits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darktable not getting picked up by gimp
Date: Fri, 09 Aug 2024 23:17:22 +0000
Message-ID: <333549.c2278868425@nixpkgs.nixlore.dev>
In-Reply-To: <333549@nixpkgs.nixlore.dev>
References: <333549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333549#issuecomment-2278868425
X-GitHub-Login: paperdigits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What version of gimp is that? This was fixed in darktable 4.6 (from the darktable side at least).

On August 9, 2024 3:53:05 PM PDT, HannesH ***@***.***> wrote:
>### Describe the bug
>Gimp does not find the darktable raw plugin, although it is installed (probably not in a path gimp expects)
>
>### Steps To Reproduce
>Steps to reproduce the behavior:
>1. install gimp (pkgs.gimp-with-plugins)
>2. install darktable (pkgs.darktable)
>3. xdg-open a raw file (in my case an .arw)
>
>### Expected behavior
>gimp (my default handler for tis filetype) opens, and then it opens darktable
>
>### Notify maintainers
>
>Darktable:
>@flosse @mrVanDalo @freyacodes @paperdigits 
>Gimp:
>@jtojnar 
>
>### Metadata
>Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
>
>```console
>***@***.***:~]$ nix-shell -p nix-info --run "nix-info -m"
> - system: `"x86_64-linux"`
> - host os: `Linux 6.6.43, NixOS, 24.11 (Vicuna), 24.11.20240728.52ec9ac`
> - multi-user?: `yes`
> - sandbox: `yes`
> - version: `nix-env (Nix) 2.18.5`
> - channels(root): `"home-manager-23.11.tar.gz, nixos-23.11"`
> - nixpkgs: `/nix/store/bcghcr9qwqmanpds017w75mcqda4fgab-source`
>
>```
>
>---
>
>Add a :+1: [reaction] to [issues you find important].
>
>[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
>[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc
>
>
>-- 
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/issues/333549
>You are receiving this because you were mentioned.
>
>Message ID: ***@***.***>
