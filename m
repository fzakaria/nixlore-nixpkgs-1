From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/boot/systemd: enable tracefs
Date: Mon, 10 Mar 2025 17:23:19 +0000
Message-ID: <388751.c2711315233@nixpkgs.nixlore.dev>
In-Reply-To: <388751@nixpkgs.nixlore.dev>
References: <388751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388751#issuecomment-2711315233
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We can also turn it off by passing kernel parameter debugfs=off.

Like I said, I don't think we'll need this because of the `ConditionPathExists=/sys/kernel/debug`. So yea, I think we just leave debugfs, at least for now. That sound good with you @flokli?
