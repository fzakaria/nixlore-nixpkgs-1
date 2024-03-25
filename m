From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_jextract_2023-11-27_(JDK_21)_=E2=86=92_22-j?= =?utf-8?q?extract+3-13_(2024/2/21)?=
Date: Mon, 25 Mar 2024 17:28:16 +0000
Message-ID: <293102.c2018529940@nixpkgs.nixlore.dev>
In-Reply-To: <293102@nixpkgs.nixlore.dev>
References: <293102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293102#issuecomment-2018529940
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PR #295440 has been merged. I gave it a quick test on macOS/aarch64 and it seems to be working. (I used it to build https://github.com/bitcoinj/secp256k1-jdk which uses JDK 22 and Panama via Gradle's Java toolchains)
