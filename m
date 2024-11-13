From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt6ct custom palette not being applied in dolphin
Date: Wed, 13 Nov 2024 17:26:25 +0000
Message-ID: <355602.c2474279359@nixpkgs.nixlore.dev>
In-Reply-To: <355602@nixpkgs.nixlore.dev>
References: <355602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355602#issuecomment-2474279359
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's working fine for me as well. Could you share the relevant config?
Also, to be sure, could you check that you are using `pkgs.kdePackages.dolphin` and *not* `pkgs.libsForQt5.dolphin`?
