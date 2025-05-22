From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: put the linker for the target platform first
Date: Thu, 22 May 2025 16:36:28 +0000
Message-ID: <408710.r2861902789@nixpkgs.nixlore.dev>
In-Reply-To: <408710@nixpkgs.nixlore.dev>
References: <408710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408710#pullrequestreview-2861902789
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I find this solution much better than the other PR. The explanation makes a lot more sense intuitively to me. It also puts the interesting observation of "later arguments override previous arguments" (interesting because those are not exactly the *same* arguments...) into the comment, which seems nice to keep in mind. Theoretically, other ordering adjustments could be made for build/host linker and also for the other tools (cc, ...). Whether that would make any sense or not is not really relevant at this stage, but this approach seems *potentially* more generic.

Reviewed-by: wolfgangwalther <wolfgangwalther@users.noreply.github.com>
