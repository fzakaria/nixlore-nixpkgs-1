From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtdeclarative: pick a patch from upstream
Date: Wed, 02 Jul 2025 17:28:34 +0000
Message-ID: <421849.c3028668696@nixpkgs.nixlore.dev>
In-Reply-To: <421849@nixpkgs.nixlore.dev>
References: <421849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421849#issuecomment-3028668696
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Who would guess that I need to rebuild `gtk4` in order to build `kdePackages.plasma-systemmonitor` after `qt6.qtdeclarative` update.
