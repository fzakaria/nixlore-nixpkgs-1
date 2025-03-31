From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_25.05_=E2=80=93_Feature_Freeze_&_Release_Blockers?=
Date: Mon, 31 Mar 2025 20:07:35 +0000
Message-ID: <393359.c2767281269@nixpkgs.nixlore.dev>
In-Reply-To: <393359@nixpkgs.nixlore.dev>
References: <393359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393359#issuecomment-2767281269
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me too, it feels too risky to update nix to 2.27 close to the release – especially in the way of complicated and partially broken packaging (see the PRs of the last few days for that). I understand that we don't want to have a 2.18 situation where an update is unavailable for an extended period of time. But moving `nix` to 2.27 (as @tomberek said), before the release before it's `nixVersions.latest` for some time nor even available in `nixVersions` seems very problematic because of it's importance to the OS.

I'd very much appreciate when you consider this again. I'm also happy for an extended discussion, but this would be better in a separate issue. Can someone open one?

(Personal note: I'm unavailable for the next ~8-9h, but will read messages after that).
