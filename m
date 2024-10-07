From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_xanmod, linux_xanmod_latest: 2024-10-04
Date: Mon, 07 Oct 2024 06:27:38 +0000
Message-ID: <346523.c2396011271@nixpkgs.nixlore.dev>
In-Reply-To: <346523@nixpkgs.nixlore.dev>
References: <346523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346523#issuecomment-2396011271
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> Did you diff the upstream kconfig for any interesting changes?

I usually check in the history of the config file if there are any separate commits (which was the case in the past, when there had been config changes). Tho I did not do a separate diff between 6.10 and 6.11 configs, but I can check in the evening, if there are other (for me unknown) changes. 

I did that in the past for a LTS variant and there had been quite some diffs between our kernel config and the xanmods, but did not yet find time to take a deeper look on each config (and why we don't activate it)For the LTS variant there are no "new" diffs.
