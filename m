From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtdeclarative: pick a patch from upstream
Date: Wed, 02 Jul 2025 17:43:39 +0000
Message-ID: <421849.c3028763814@nixpkgs.nixlore.dev>
In-Reply-To: <421849@nixpkgs.nixlore.dev>
References: <421849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421849#issuecomment-3028763814
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, verified that this fixes `kdePackages.plasma-systemmonitor` build (on 25.05, libksysguard without qtwebengine).
