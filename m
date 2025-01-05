From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd initrd does not manage hardware watchdog
Date: Sun, 05 Jan 2025 22:31:40 +0000
Message-ID: <370446.c2571772471@nixpkgs.nixlore.dev>
In-Reply-To: <370446@nixpkgs.nixlore.dev>
References: <370446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370446#issuecomment-2571772471
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm. This is a category of bug that we have with systemd stage 1. For which parts do we copy the stage 2 config and for which parts do we have a separate stage 1 config? At the moment almost everything has a separate stage 1 config.
