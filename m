From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kavita: 0.7.13 -> 0.8.0
Date: Thu, 18 Apr 2024 23:41:14 +0000
Message-ID: <302369.c2065492257@nixpkgs.nixlore.dev>
In-Reply-To: <302369@nixpkgs.nixlore.dev>
References: <302369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302369#issuecomment-2065492257
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 302369` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  1 package built:

- kavita

~~I see no indication on hydra of kavita ever having built on darwin. Please mark it broken on darwin or reduce remove it from platforms.~~

meta.platforms=linux is set, must be a ofborg oopsie. LGTM
