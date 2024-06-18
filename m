From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] authelia: 4.37.5 -> 4.38.9
Date: Tue, 18 Jun 2024 20:01:45 +0000
Message-ID: <299309.c2176863405@nixpkgs.nixlore.dev>
In-Reply-To: <299309@nixpkgs.nixlore.dev>
References: <299309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299309#issuecomment-2176863405
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I don't know if it could help but I use this pr to overlay the authelia package and since the last push, I get a hash mismatch:
```console
error: hash mismatch in fixed-output derivation '/nix/store/aq4s7c04kkjl5zbsi6q8iv3dv5i7zprn-authelia-web-pnpm-deps.drv':
         specified: sha256-xhn8+eBf0pF1ujglIoBmj0E1+B3YngEESb/SZlR4Ugk=
            got:    sha256-2kABLWeelTml1tcxcgWLHWv/SNqwGxJB+VExusnd+KI=
error: 1 dependencies of derivation '/nix/store/7zhha0394q4jkf77m5wv11rvf63a04wc-authelia-web-4.38.9.drv' failed to build
error: 1 dependencies of derivation '/nix/store/7y62sqb1ab00pmar1n47k5srp9vvf1rr-authelia-4.38.9.drv' failed to build
error: 1 dependencies of derivation '/nix/store/2j98ynd7vwanaal5772yyfk4b9y899w6-unit-authelia-main.service.drv' failed to build
```

And just a question but is there an easy method to use the new service from this PR like overlays ?
