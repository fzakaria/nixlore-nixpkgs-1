From: "s9gf4ult" <s9gf4ult@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_anki_25.02.5_=E2=86=92_25.07?=
Date: Thu, 10 Jul 2025 10:02:43 +0000
Message-ID: <422471.c3056700254@nixpkgs.nixlore.dev>
In-Reply-To: <422471@nixpkgs.nixlore.dev>
References: <422471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422471#issuecomment-3056700254
X-GitHub-Login: s9gf4ult
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Guanran928  Actually they have -bin version inside of the `anki-linux.tar.zst` there is `launcher.amd64` which looks like a statically linked ELF. I guess we could patch the `anki-bin` derivation for that.
