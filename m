From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/paperless: granian asginl dumped core while starting paperless
Date: Sun, 08 Jun 2025 09:49:36 +0000
Message-ID: <414214.c2953831427@nixpkgs.nixlore.dev>
In-Reply-To: <414214@nixpkgs.nixlore.dev>
References: <414214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414214#issuecomment-2953831427
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't mind, but the Granian issue is also REALLY SUSPICIOUS.

Oh definitely! I just don't think I can reproduce it reliably enough to be able to debug it within a reasonable time frame. Even assuming the core dump is fixed, I'm suspicious that the worker lockup is a second unrelated issue. Ideally I'd like to get the nixpkgs upstream paperless version into a reliable state before more people will run into similar issues.

---

> and restoring data from backup resolved the issue, and 2.15.3 was already using granian

There seem to be several issues at play here, I'm not sure what can be attributed to granian in the end. I just noticed that the version before granian had no lock up issues or coredumps.
