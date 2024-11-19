From: "erikeah" <erikeah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_dart:_fix_nativeBuildInputs,_buildInputs_and_en?= =?utf-8?q?v_are_not_accesible_in=E2=80=A6?=
Date: Tue, 19 Nov 2024 07:13:49 +0000
Message-ID: <356777.c2484866136@nixpkgs.nixlore.dev>
In-Reply-To: <356777@nixpkgs.nixlore.dev>
References: <356777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356777#issuecomment-2484866136
X-GitHub-Login: erikeah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RossComputerGuy, I run nix develop --unpack .#flutterPackages-source.v3_24 and once unpack failed caused of wrong hash. I replaced with correct hash. The same with 3_26 and 3_27.
