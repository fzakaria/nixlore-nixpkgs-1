From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_blockbench-electron_4.8.1_=E2=86=92_4.9.3?=
Date: Tue, 09 Jan 2024 06:30:51 +0000
Message-ID: <279495.c1882484616@nixpkgs.nixlore.dev>
In-Reply-To: <279495@nixpkgs.nixlore.dev>
References: <279495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279495#issuecomment-1882484616
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, so I took a look at updating blockbench to a version with uses `electron_26` and but it looks like after 2 seconds, electron crashes. It's probably got to do something with `electron-remote`, but I don't have much experience with it. Tried to debug it with `--enable-logging`, but it didn't really show me anything helpful. I even tried packaging from source, but it has the same issue.
