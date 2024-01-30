From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: 2.38-27 -> 2.38-44 and patch for glibc possible memory corruption in qsort()
Date: Tue, 30 Jan 2024 20:32:20 +0000
Message-ID: <285050.c1917841490@nixpkgs.nixlore.dev>
In-Reply-To: <285050@nixpkgs.nixlore.dev>
References: <285050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285050#issuecomment-1917841490
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.qualys.com/2024/01/30/qsort.txt

> 2024-01-16: We backported commit b9390ba to all current and past stable
> versions of the glibc, and sent this patch and a draft of our advisory
> to the linux-distros@openwall (to piggyback on the glibc embargo for
> CVE-2023-6246). They immediately acknowledged receipt of our email.

The related patch seems to be missing in https://sourceware.org/git/?p=glibc.git;a=log;h=refs/heads/release/2.38/master 

I used the Debian patch in the meantime...
