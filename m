From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spamassassin: disable intermittently failing test
Date: Fri, 20 Oct 2023 11:46:09 +0000
Message-ID: <262240.c1772587784@nixpkgs.nixlore.dev>
In-Reply-To: <262240@nixpkgs.nixlore.dev>
References: <262240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262240#issuecomment-1772587784
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Eww, now I tried it and got
```
Test Summary Report
-------------------
t/spamd_ssl.t                   (Wstat: 1536 (exited 6) Tests: 9 Failed: 6)
  Failed tests:  2, 4-5, 7-9
  Non-zero exit status: 6
Files=209, Tests=3643, 314 wallclock secs ( 1.70 usr  0.31 sys + 202.73 cusr 74.95 csys = 279.69 CPU)
Result: FAIL
Failed 1/209 test programs. 6/3643 subtests failed.
```

EDIT: the machine was not overloaded.  1-minute load average around 5 on a 24-core while running this.
