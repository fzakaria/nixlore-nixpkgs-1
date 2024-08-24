From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QTPass segfaults
Date: Sat, 24 Aug 2024 10:30:03 +0000
Message-ID: <336760.c2308329744@nixpkgs.nixlore.dev>
In-Reply-To: <336760@nixpkgs.nixlore.dev>
References: <336760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336760#issuecomment-2308329744
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your report. I cannot reproduce this either with the exact version you are using.

Please make sure that all parts of your system are on the same version (system config, user profile, home-manager, etc). In the past I had problems with QT apps, when the systems QT library version differed from the one applications have been built with. While things like this should be handled by nix, they are certainly not for QT.
