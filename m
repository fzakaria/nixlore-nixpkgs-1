From: "0mniteck" <0mniteck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_signal-desktop(aarch64-linux)_7.36.0_?= =?utf-8?q?=E2=86=92_7.42.0?=
Date: Sat, 01 Mar 2025 08:50:54 +0000
Message-ID: <382881.c2692076756@nixpkgs.nixlore.dev>
In-Reply-To: <382881@nixpkgs.nixlore.dev>
References: <382881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382881#issuecomment-2692076756
X-GitHub-Login: 0mniteck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I base my builds on https://github.com/signalapp/Signal-Desktop/tree/main/reproducible-builds 

I look at their CI runs to make sense of what is changing https://github.com/signalapp/Signal-Desktop/actions/runs/13554574678/job/37886210750

But have limited time to work on issues, right now the switch to `pnpm` seems to be causing network timeout issues on my builds
