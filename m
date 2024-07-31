From: "michaelgrahamevans" <michaelgrahamevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: switcheroo: Error While Processing: "cannot generate command"
Date: Wed, 31 Jul 2024 17:06:36 +0000
Message-ID: <330390.c2260978657@nixpkgs.nixlore.dev>
In-Reply-To: <330390@nixpkgs.nixlore.dev>
References: <330390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330390#issuecomment-2260978657
X-GitHub-Login: michaelgrahamevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops, I had `imagemagick` in my path when I originally packaged and tested this. I have added it as a dependency in https://github.com/NixOS/nixpkgs/pull/331334 and tested it with `nix-shell --pure` this time.

Thank you for trying the flatpak and reporting it here first instead of upstream :slightly_smiling_face:
