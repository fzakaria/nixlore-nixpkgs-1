From: "bbenne10" <bbenne10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Evremap: Only supports keys with fully alphabetic names
Date: Mon, 10 Mar 2025 14:53:02 +0000
Message-ID: <387975.c2710870901@nixpkgs.nixlore.dev>
In-Reply-To: <387975@nixpkgs.nixlore.dev>
References: <387975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387975#issuecomment-2710870901
X-GitHub-Login: bbenne10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I misread the regex, unfortunately. You're correct: It only adds a new BTN prefix. I'll open a PR that fixes the regex, accounting for the prefix. I'll then label appropriately for backport.
