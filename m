From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gnu-efi: 3.0.18 -> 4.0.0, adopt, modernise; gnu-efi_3: init at 3.0.19
Date: Sat, 15 Mar 2025 14:40:49 +0000
Message-ID: <388761.c2726674191@nixpkgs.nixlore.dev>
In-Reply-To: <388761@nixpkgs.nixlore.dev>
References: <388761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388761#issuecomment-2726674191
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the rEFInd package's maintainer is dropping maintainership (see #389919). I've removed the request for review assuming they wouldn't be interested.

I really don't want to break the rEFInd package so we can wait maybe a week before merging this just to see if anyone finds issues with the patch I introduced to rEFInd. However, I doubt anyone will and considering
- there's no NixOS module for rEFInd for me to test,
- rEFInd's tests pass, and
- I can boot rEFInd in QEMU;

there's nothing else I can do to further confirm this doesn't break rEFInd.
