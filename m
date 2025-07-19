From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linuxPackages.broadcom_sta: add fixes, patches for kernel 6.15, and security notices
Date: Sat, 19 Jul 2025 22:57:04 +0000
Message-ID: <421163.c3092616730@nixpkgs.nixlore.dev>
In-Reply-To: <421163@nixpkgs.nixlore.dev>
References: <421163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421163#issuecomment-3092616730
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uhh, this makes the installer ISO insecure all of a sudden, I think. I just got [this failure](https://github.com/dtomvan/puntbestanden/actions/runs/16393520081/job/46322591653?pr=7#step:6:871) after updating.

Should `broadcom_sta` get removed from the ISO? Also this related issue just popped up: https://github.com/NixOS/nixpkgs/issues/426765
