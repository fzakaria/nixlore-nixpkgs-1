From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mautrix-signal: 0.7.3 -> 0.7.4
Date: Sun, 22 Dec 2024 20:49:50 +0000
Message-ID: <367446.c2558594768@nixpkgs.nixlore.dev>
In-Reply-To: <367446@nixpkgs.nixlore.dev>
References: <367446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367446#issuecomment-2558594768
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the mautrix-signal module's systemd settings need adjustments.

Right, I use my own module, hence I didn't encounter that (sent messages successfully with that update already).
Sometimes systemd writes into the journal (and dmesg) what triggered this, so you may wantt o check.
