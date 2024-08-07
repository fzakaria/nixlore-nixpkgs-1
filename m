From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_signal-desktop_(aarch64)_7.5.1_=E2=86=92_7.?= =?utf-8?q?18.0?=
Date: Wed, 07 Aug 2024 11:09:08 +0000
Message-ID: <332971.c2273215455@nixpkgs.nixlore.dev>
In-Reply-To: <332971@nixpkgs.nixlore.dev>
References: <332971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332971#issuecomment-2273215455
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @youwen5, thank you for reporting this. Signal does not provide packages for linux-aarch64, we use a [community provided release](https://github.com/0mniteck/Signal-Desktop-Mobian) that has not been updated for a while. I [created an issue](https://github.com/0mniteck/Signal-Desktop-Mobian/issues/8) to ask upstream about a new release.
