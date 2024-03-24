From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_rustup_error_:_rustc_:_=E2=80=9Ccannot_execute:_required_fi?= =?utf-8?q?le_not_found=E2=80=9D=3F?=
Date: Sun, 24 Mar 2024 19:51:59 +0000
Message-ID: <298671.c2016924661@nixpkgs.nixlore.dev>
In-Reply-To: <298671@nixpkgs.nixlore.dev>
References: <298671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298671#issuecomment-2016924661
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you tried removing those cargo/rustc versions? There is no GC protection so you might have to re-install the tool chain. Rustup in nixpkgs is patched to run patchelf on binaries.
