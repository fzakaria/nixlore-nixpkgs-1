From: "Al2Klimov" <Al2Klimov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Don't include efivar and efibootmgr if hostPlatform.is32bit
Date: Fri, 05 Sep 2025 22:59:09 +0000
Message-ID: <420959.c3259968033@nixpkgs.nixlore.dev>
In-Reply-To: <420959@nixpkgs.nixlore.dev>
References: <420959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420959#issuecomment-3259968033
X-GitHub-Login: Al2Klimov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Better would be to fix the code (e.g. using %jd and an (intmax_t) cast), preferably upstream

:white_check_mark: Done: https://github.com/rhboot/efivar/commit/a629c47059e76f971269b76f0f00cee2e991f427
