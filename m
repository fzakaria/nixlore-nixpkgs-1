From: "programmerlexi" <programmerlexi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limine: add support for secure boot through sbctl
Date: Sat, 24 May 2025 21:24:48 +0000
Message-ID: <408387.c2907059687@nixpkgs.nixlore.dev>
In-Reply-To: <408387@nixpkgs.nixlore.dev>
References: <408387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408387#issuecomment-2907059687
X-GitHub-Login: programmerlexi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sbctl getting added is the case whether secure boot is enabled or not (due to how this module is written (initial version didn't have that)).

As for the plymouth and initrd closures, those aren't getting touched by this module at all...

Looking at the head commit and the commit before it, this doesn't look like user error either (from what i can tell).

But it most likely is not caused by this patch.

@joshprk please open up an issue for this.
