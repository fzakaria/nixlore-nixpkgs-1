From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix SSH in initrd
Date: Mon, 01 Jul 2024 12:58:52 +0000
Message-ID: <323796.c2200078883@nixpkgs.nixlore.dev>
In-Reply-To: <323796@nixpkgs.nixlore.dev>
References: <323796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323796#issuecomment-2200078883
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like there's a new `SshdSessionPath` option for `sshd_config`. The section in the manpage says `This option is intended for use by tests.` but uh... I don't know if we have a more reasonable option.
