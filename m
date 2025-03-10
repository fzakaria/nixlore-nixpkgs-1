From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/boot/systemd: enable tracefs
Date: Mon, 10 Mar 2025 17:17:00 +0000
Message-ID: <388751.c2711299532@nixpkgs.nixlore.dev>
In-Reply-To: <388751@nixpkgs.nixlore.dev>
References: <388751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388751#issuecomment-2711299532
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli If there's no harm in leaving debugfs around, we probably should. I think the `ConditionPathExists=/sys/kernel/debug` will cause it to be disabled implicitly when a kernel doesn't support it, and if the kernel supports it I don't see a reason to kick it out.
