From: "pan93412" <pan93412@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graalvm-ce: 22.0.0 -> 22.0.1
Date: Mon, 08 Jul 2024 17:57:10 +0000
Message-ID: <325595.c2214834811@nixpkgs.nixlore.dev>
In-Reply-To: <325595@nixpkgs.nixlore.dev>
References: <325595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325595#issuecomment-2214834811
X-GitHub-Login: pan93412
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why does this package have an IFD in the `default.nix`? Suppose it's outside the scope of this PR though

I think it is for making the generation more user-friendly? https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/graalvm/community-edition/update.sh

I am not sure about it though. I update it with the script above.
