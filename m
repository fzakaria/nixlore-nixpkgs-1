From: "FireyFly" <FireyFly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-option` needs rewriting
Date: Wed, 22 May 2024 13:32:52 +0000
Message-ID: <293543.c2124811512@nixpkgs.nixlore.dev>
In-Reply-To: <293543@nixpkgs.nixlore.dev>
References: <293543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293543#issuecomment-2124811512
X-GitHub-Login: FireyFly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh.. interesting, I just noticed in the release notes for 20.04:

> - `nixos-option` has been rewritten in C++, speeding it up, improving correctness, and adding a `-r` option which prints all options and their values recursively.

Indeed it seems to have been a shellscript before that, e.g. [on the nixos-19.09 branch][1], and looking at the script it seems the C++ rewrite already lost a couple features from the shellscript version..

I think I do prefer my version, but I guess it'd always be an option to go back to that too

[1]: https://github.com/NixOS/nixpkgs/blob/75f4ba05c63be3f147bcc2f7bd4ba1f029cedcb1/nixos/modules/installer/tools/nixos-option.sh
