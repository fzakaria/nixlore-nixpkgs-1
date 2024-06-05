From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnulib: Fix path to perl in prefix-gnulib-mk
Date: Wed, 05 Jun 2024 18:55:14 +0000
Message-ID: <274161.c2150746898@nixpkgs.nixlore.dev>
In-Reply-To: <274161@nixpkgs.nixlore.dev>
References: <274161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274161#issuecomment-2150746898
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One cause for the build failures could be that the update-copyright script is not properly invoked from idutils as it appears odd to me that `$ARGV` is empty as well as `$_` the default input or search space variable… 🤔 

Here are links to gnulib's update-copyright (respecting the `src.rev` used in nixpkgs):
* [`coreutils/gnulib/build-aux/update-copyright:171`](https://github.com/coreutils/gnulib/blob/2dd1a7984c6b3e6056cef7e3f9933e0039c21634/build-aux/update-copyright#L171)
* [`coreutils/gnulib/build-aux/update-copyright:177`](https://github.com/coreutils/gnulib/blob/2dd1a7984c6b3e6056cef7e3f9933e0039c21634/build-aux/update-copyright#L177)
* [`coreutils/gnulib/build-aux/update-copyright:293`](https://github.com/coreutils/gnulib/blob/2dd1a7984c6b3e6056cef7e3f9933e0039c21634/build-aux/update-copyright#L293)
