From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: remove domenkozar from maintainers
Date: Tue, 10 Jun 2025 14:02:30 +0000
Message-ID: <415576.r2913735631@nixpkgs.nixlore.dev>
In-Reply-To: <415576@nixpkgs.nixlore.dev>
References: <415576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415576#pullrequestreview-2913735631
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you run treefmt? Ideally, also remove `with lib.maintainers;` from any now-empty lists.

---

Note you don't need commit bit to maintain packages, indeed I suspect most maintainers aren't committers.

But if you no longer _want_ to maintain them, that's another matter; I can understand a loss of motivation given the circumstances.

---

Although I don't want to suggest "holding maintainership to ransom," maybe you'd like to wait for ongoing discussions to conclude first? E.g. https://github.com/NixOS/org/issues/121
