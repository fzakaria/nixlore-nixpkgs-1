From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_dart:_fix_nativeBuildInputs,_buildInputs_and_en?= =?utf-8?q?v_are_not_accesible_in=E2=80=A6?=
Date: Tue, 19 Nov 2024 07:03:13 +0000
Message-ID: <356777.c2484851303@nixpkgs.nixlore.dev>
In-Reply-To: <356777@nixpkgs.nixlore.dev>
References: <356777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356777#issuecomment-2484851303
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could I update the hash mismatch in this PR?

How did you update the hashes? Did you use the update script? The update script is broken after the `*Platform` -> `stdenv.*Platform` PR.
