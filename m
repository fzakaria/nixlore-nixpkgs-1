From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/paperless: granian asginl dumped core while starting paperless
Date: Sun, 08 Jun 2025 11:02:28 +0000
Message-ID: <414214.c2953940517@nixpkgs.nixlore.dev>
In-Reply-To: <414214@nixpkgs.nixlore.dev>
References: <414214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414214#issuecomment-2953940517
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would recommend switching back to gunicorn if possible.

Unless upstream is going back there is not much we can do. We are definitely not going to divert from what upstream is doing as it involves code changes beyond what I am comfortable doing in NixOS.

The coredumps should be fixed when we switch to mimalloc for granian.

---

When creating issues please ping maintainers. I am not monitoring the issues.
