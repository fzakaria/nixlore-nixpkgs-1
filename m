From: "aikooo7" <aikooo7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_solana-cli_1.14.23=E2=86=92_1.16.27?=
Date: Sat, 13 Jan 2024 02:38:12 +0000
Message-ID: <280604.c1890265164@nixpkgs.nixlore.dev>
In-Reply-To: <280604@nixpkgs.nixlore.dev>
References: <280604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280604#issuecomment-1890265164
X-GitHub-Login: aikooo7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @arijoon, I was able make the building script work so solana-cli is updated to 1.16.27 expect solana has bug in a [specific library](https://github.com/lu-zero/autotools-rs/) which doesn't let me compile.

The issue was already reported back back in 22 november 2023: solana-labs/solana#34203

So until is fixed I can't do anything more, as soon as it is fixed I will post my pr
