From: "sunsetkookaburra" <sunsetkookaburra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_`libfprint-2-tod1-broadcom`_5.12.018_?= =?utf-8?q?=E2=86=92_6.1.26?=
Date: Fri, 06 Jun 2025 23:59:51 +0000
Message-ID: <343133.c2951246109@nixpkgs.nixlore.dev>
In-Reply-To: <343133@nixpkgs.nixlore.dev>
References: <343133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343133#issuecomment-2951246109
X-GitHub-Login: sunsetkookaburra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually there's more trouble with the Broadcom driver itself when it goes `Unassigned` after deep sleep - it then uses `bcmCitadel_1.otp` instead of `_7`. It doesn't seem to affect anything as far as I can tell, but makes me uncomfortable. I'll submit a bug report to launchpad later today.
