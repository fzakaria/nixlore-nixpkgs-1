From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bcachefs: unlock-bcachefs-*.service fails with `device = "UUID=..."`
Date: Fri, 07 Jun 2024 14:40:34 +0000
Message-ID: <317901.c2154986975@nixpkgs.nixlore.dev>
In-Reply-To: <317901@nixpkgs.nixlore.dev>
References: <317901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317901#issuecomment-2154986975
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That workaround does work, because it switches from `UUID=` to an absolute device path. However that systemd bug is not at all relevant in this issue. It's entirely our own fault with how we generate our `unlock-bcachefs-*` services.

I think I should have been more clear with exactly what bug I'm describing. I'll update the description
