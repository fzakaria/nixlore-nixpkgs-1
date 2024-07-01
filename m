From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] systemd: 255.9 -> 256.2
Date: Mon, 01 Jul 2024 22:42:39 +0000
Message-ID: <307068.c2201259206@nixpkgs.nixlore.dev>
In-Reply-To: <307068@nixpkgs.nixlore.dev>
References: <307068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307068#issuecomment-2201259206
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@layus 

> Would you consider splitting autoPatchelfHook changes in a separate PR ? Having both merged is going to make this one hard to merge and to test. I could easily iterate on a separate PR and contribute to the autoPatchelf changes.

This is a little tricky. Those changes are a prerequisite for systemd 256. I would be happy to make it a new PR, ~~but it *needs* to receive fairly high priority attention, as we're already behind on updating to systemd 256.~~ meh, sorry for the false sense of urgency. This update isn't important enough to consider urgent.
