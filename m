From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: Fix regression in builder script
Date: Sat, 10 Aug 2024 08:12:03 +0000
Message-ID: <323962.c2280218267@nixpkgs.nixlore.dev>
In-Reply-To: <323962@nixpkgs.nixlore.dev>
References: <323962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323962#issuecomment-2280218267
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tried running the tests but seems that there is still an issue:
`/nix/store/7r50d66zzf5xny6qfrb10lncxnmzscr3-install-systemd-boot.sh: line 2: /nix/store/5fh2av2banx7hckx6dxiwfya7b7p4ldl-systemd-boot-builder/bin/systemd-boot-builder: Not a directory`
