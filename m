From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] otb: init at 9.0.0
Date: Sun, 21 Jul 2024 15:19:30 +0000
Message-ID: <325630.c2241665236@nixpkgs.nixlore.dev>
In-Reply-To: <325630@nixpkgs.nixlore.dev>
References: <325630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325630#issuecomment-2241665236
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @daspk04 To be honst, I not a specialist in packing. I can't comment much on the more detailed parts of your submission, which I not familiar with these things.
>
> But the things I could suggest is follow:
>
> 1. You **should** try to use nixfmt-rfc-style to format your code.
>    maybe you could run something like `nix run .#nixfmt-rfc-style -- pkgs/by-name/otb/<specify file>` to formatting your file base on [[RFC 0166] Nix formatting, take two rfcs#166](https://github.com/NixOS/rfcs/pull/166)

Thanks @jackyliu16. I have formatted using the nixfmt-rfc-style.

> 2. You **may** consider to use override to cover some Attr in `pkgs/development/libraries/itk` , rather than recreate a package . (maybe you could use it's generate.nix file ?, I not sure)

As suggested by @SuperSandro2000  [c.f](https://github.com/NixOS/nixpkgs/pull/325630#discussion_r1675563125), either override or local to the package I followed the second approach as it seemed easier and more logical to me, possibly can be done using overwrite but I'm still not sure how to do it for now😅
