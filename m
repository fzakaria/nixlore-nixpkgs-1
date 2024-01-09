From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_blockbench-electron_4.8.1_=E2=86=92_4.9.3?=
Date: Tue, 09 Jan 2024 08:40:08 +0000
Message-ID: <279495.c1882624006@nixpkgs.nixlore.dev>
In-Reply-To: <279495@nixpkgs.nixlore.dev>
References: <279495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279495#issuecomment-1882624006
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, so I did some more testing, and it looks like `electron_26` itself is the issue, `electron_27` and above work fine.
I'll make a PR with the update.
