From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bcachefs: unlock-bcachefs-*.service fails with `device = "UUID=..."`
Date: Fri, 04 Apr 2025 21:18:08 +0000
Message-ID: <317901.c2779747440@nixpkgs.nixlore.dev>
In-Reply-To: <317901@nixpkgs.nixlore.dev>
References: <317901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317901#issuecomment-2779747440
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be clear, this issue is trivial to workaround by replacing `device = "UUID=...";` with `device = "/dev/disk/by-uuid/...";`.
