From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.qt5.qtwebengine: fix build with clang
Date: Mon, 25 Nov 2024 07:08:48 +0000
Message-ID: <358759.c2497034096@nixpkgs.nixlore.dev>
In-Reply-To: <358759@nixpkgs.nixlore.dev>
References: <358759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358759#issuecomment-2497034096
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emilazy Changed to using fetchpatch to directly use the upstream patch and switched to staging.
