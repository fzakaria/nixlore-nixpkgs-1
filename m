From: "ninofaivre" <ninofaivre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_nixos/paperless:_Update_PrivateNetwork_in_case_?= =?utf-8?q?of_using_SQLite_for_pa=E2=80=A6?=
Date: Thu, 10 Apr 2025 08:41:36 +0000
Message-ID: <388414.c2792007024@nixpkgs.nixlore.dev>
In-Reply-To: <388414@nixpkgs.nixlore.dev>
References: <388414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388414#issuecomment-2792007024
X-GitHub-Login: ninofaivre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is still two things I'm not sure about :
1) A conflict with config.services.paperless.environmentFile by setting PAPERLESS_DBHOST in it. ([see](https://github.com/NixOS/nixpkgs/pull/388414#issuecomment-2708831260))
2) Is ```lib.hasPrefix "/" cfg.settings.PAPERLESS_DBHOST``` enough to check if PAPERLESS_DBHOST is a socket ? From my research unix:/// format can't be used because django don't accept it.
