From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/timekpr: init at 0.5.8
Date: Tue, 24 Jun 2025 09:03:58 +0000
Message-ID: <419487.r2952666285@nixpkgs.nixlore.dev>
In-Reply-To: <419487@nixpkgs.nixlore.dev>
References: <419487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419487#pullrequestreview-2952666285
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your contribution!

---

I'm on my phone so haven't read everything in detail yet, but here's some early feedback. In particular, I've skipped over the details of the pre/post patch & install hooks, and your setup script.

---

I'd suggest figuring out which build system upstream is using and trying to find similar examples in nixpkgs. The nixpkgs reference manual may be helpful here.

---

Additionally, not mentioned in my feedback below, it'd be nice to have some testing; e.g. `pytestCheckHook` and/or `pythonImportsCheck`. See https://nixos.org/manual/nixpkgs/unstable/#testing-python-packages
