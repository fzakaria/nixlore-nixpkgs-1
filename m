From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.qrcode: 8.0 -> 8.2
Date: Sun, 11 May 2025 20:59:18 +0000
Message-ID: <403126.c2870194622@nixpkgs.nixlore.dev>
In-Reply-To: <403126@nixpkgs.nixlore.dev>
References: <403126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403126#issuecomment-2870194622
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, isn't `maintainers` in lib? I see 8707 lines containing `with lib.maintainers` and 14410 containing `with maintainers`, I'd guess since the latter is more popular we would keep the `with lib` as-is?

In any case, I'd be happy to change that but would rather do that in a zero-diff PR to avoid stalling the version bump here.
