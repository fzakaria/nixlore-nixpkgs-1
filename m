From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_python311Packages.tpm2-pytss:_2.1.0_=E2=86=92_2?= =?utf-8?q?.2.0?=
Date: Sun, 11 Feb 2024 09:12:57 +0000
Message-ID: <287717.c1937485488@nixpkgs.nixlore.dev>
In-Reply-To: <287717@nixpkgs.nixlore.dev>
References: <287717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287717#issuecomment-1937485488
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

huuum, how about we split that:
 - first fix the cryptography breakage (https://github.com/NixOS/nixpkgs/pull/287804)
 - then handle the upgrade? (and lack of publication on pypi)
 
 
 Otherwise looks good to me.
