From: "txkyel" <txkyel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Backporting strategy for yazi plugins?
Date: Sat, 14 Jun 2025 10:52:51 +0000
Message-ID: <416356.c2972610818@nixpkgs.nixlore.dev>
In-Reply-To: <416356@nixpkgs.nixlore.dev>
References: <416356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416356#issuecomment-2972610818
X-GitHub-Login: txkyel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would opt for "backport everything" because there's no reason for gatekeeping users for half a year.

I recently switched to stable to allow for frequent updates while avoiding having to manually fix breaking changes. If you guys opt for the "backport everything" approach then you would have to follow the [acceptable for release](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-acceptable-for-releases) guidelines more closely for backports.

As the user who initiated this conversation, I don't mind being "gatekept" from changes until the next release. I would prefer just security updates if it helps reduce the burden on you guys (thanks for all the hard work). Perhaps the better approach to not backport unless a security update is included or a backport is requested? Instead of having to scrutinize and test every update's suitability for a backport.
