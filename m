From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github: add k3s label
Date: Tue, 07 May 2024 15:49:53 +0000
Message-ID: <309867.c2098780585@nixpkgs.nixlore.dev>
In-Reply-To: <309867@nixpkgs.nixlore.dev>
References: <309867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309867#issuecomment-2098780585
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> that's too specific, if we set a label for every package in nixpkgs it doesn't scale. 

K3s is heavy on upkeep, be it for it's complexity or for the timely releases that require changes. There are ~8 maintainers (in and out, some are not listed) and issues pop up often. And usually are hard to solve, requiring collaboration and are costly in time. Also K3s may become a team because there are release considerations for being stateful and requiring proper migration.

I expect the number of PRs/Issues to keep increasing.

![image](https://github.com/NixOS/nixpkgs/assets/5861043/5c025f3d-1759-401c-a9c5-83735f8f1263)
https://github.com/NixOS/nixpkgs/pulls?q=k3s+

At which number of issues+PRs a label is considered acceptable?

> Would a `kubernetes` label be ok ?

Unfortunately K3s and (NixOS) Kubernetes are different distributions with different cycles, issues, etc. There isn't overlap. So a Kubernetes label for K3s maintainers would be useless.

Looking up into labels to understand the criteria / magic number:

* Jupyter:
  ![image](https://github.com/NixOS/nixpkgs/assets/5861043/62ee8ff4-0555-49bb-a6aa-5080a36273c4)
  https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%226.topic%3A+jupyter%22

* Musl:
  ![image](https://github.com/NixOS/nixpkgs/assets/5861043/35fb3a71-0bb0-41b5-a529-ccde1b846eaf)
  https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%226.topic%3A+musl%22+

* PHP:
  ![image](https://github.com/NixOS/nixpkgs/assets/5861043/00067be8-854a-42ef-bdd6-c9478a3938f2)
  https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%226.topic%3A+php%22+

The labels I mentioned might be on the lower side. But still, we can wait until we reach the magic number for a label. Just let me know what the number is. And I close this issue to re-open when/if threshold has been reached.
