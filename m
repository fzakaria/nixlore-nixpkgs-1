From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.system76-acpi: fix build
Date: Wed, 14 May 2025 23:00:40 +0000
Message-ID: <407169.c2881782067@nixpkgs.nixlore.dev>
In-Reply-To: <407169@nixpkgs.nixlore.dev>
References: <407169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407169#issuecomment-2881782067
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you squash those commits?

I made 2 commits on purpose to set the build fix apart from the other changes since the [commit conventions](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions) state that you should:

> - Create a commit for each logical unit.

Grouping the non-fix improvements in a separate commit makes sense to me, but please let me know what you think.
