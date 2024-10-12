From: "CHN-beta" <CHN-beta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_lenovo-legion_0.0.12_=E2=86=92_current_mast?= =?utf-8?q?er?=
Date: Sat, 12 Oct 2024 04:04:00 +0000
Message-ID: <348022.c2408342303@nixpkgs.nixlore.dev>
In-Reply-To: <348022@nixpkgs.nixlore.dev>
References: <348022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348022#issuecomment-2408342303
X-GitHub-Login: CHN-beta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Simply updating src does not work, `substituteInPlace` in `postPatch` will fail.
