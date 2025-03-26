From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs, (emacs30-nox): emacsPackages no longer visible(?) to emacs
Date: Wed, 26 Mar 2025 07:04:14 +0000
Message-ID: <388829.c2753419981@nixpkgs.nixlore.dev>
In-Reply-To: <388829@nixpkgs.nixlore.dev>
References: <388829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388829#issuecomment-2753419981
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought the number of packages affected by the issue that #392928 fixes is small given what people said here.  So I posted how to fix it locally instead of pushing a temp fix to Nixpkgs.  However, after seeing [another][1] report (cc @johnhamelink), it seems the number is not small.  Maybe it is better to push a [temp fix][2] to Nixpkgs.

[2]: https://github.com/NixOS/nixpkgs/pull/393314
[1]: https://github.com/nix-community/emacs-overlay/issues/486
