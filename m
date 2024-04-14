From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_24.05_=E2=80=94_Feature_Freeze_&_Release_Blockers?=
Date: Sun, 14 Apr 2024 09:40:49 +0000
Message-ID: <303286.c2053985902@nixpkgs.nixlore.dev>
In-Reply-To: <303286@nixpkgs.nixlore.dev>
References: <303286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303286#issuecomment-2053985902
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if this should be considered a blocker but without ~https://github.com/NixOS/nixpkgs/pull/299589~ #305920 `composable_kernel` in the ROCm packages is not cached by hydra and since it takes multiple hours to build even on a 64 core machine it's essentially unusable without the cache.

Cc @mschwaig
