From: "n8raid" <n8raid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: spamassassin
Date: Wed, 22 Apr 2026 21:11:24 +0000
Message-ID: <401737.c4299995864@nixpkgs.nixlore.dev>
In-Reply-To: <401737@nixpkgs.nixlore.dev>
References: <401737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401737#issuecomment-4299995864
X-GitHub-Login: n8raid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumping issue, cannot update my nixos flakes system. I tried pulling in latest `unstable.evolution` and failing to build spam
```
error: Cannot build '/nix/store/j74l5afa0xfw8hc3d8aan0bsiram0j8r-perl5.42.0-SpamAssassin-4.0.1.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/d3hxbyld00jckqknhvcjw9in38gn86s1-perl5.42.0-SpamAssassin-4.0.1
         /nix/store/sfbizv9bbl4lg3yf78b8vgrlawqiyb3j-perl5.42.0-SpamAssassin-4.0.1-devdoc
       Last 25 log lines:
       > t/wlbl_uri.t ...................... ok
       > t/sql_based_whitelist.t ........... ok
       > t/spamd_client.t .................. ok
       > t/sql_based_welcomelist.t ......... ok
       > t/whitelist_from.t ................ ok
       > t/welcomelist_from.t .............. ok
       > t/whitelist_addrs.t ............... ok
       > t/spamd_whitelist_leak.t .......... ok
       > t/welcomelist_addrs.t ............. ok
       > t/strip2.t ........................ ok
       > t/spamd_hup.t ..................... ok
       > t/timeout.t ....................... ok
       > t/spamd_kill_restart.t ............ ok
       > t/spamd_kill_restart_rr.t ......... ok
       > t/debug.t ......................... ok
       >
       > Test Summary Report
       > -------------------
       > t/spamd_ssl.t                   (Wstat: 1536 (exited 6) Tests: 9 Failed: 6)
       >   Failed tests:  2, 4-5, 7-9
       >   Non-zero exit status: 6
       > Files=216, Tests=3673, 312 wallclock secs ( 1.45 usr  0.38 sys + 224.70 cusr 75.49 csys = 302.02 CPU)
       > Result: FAIL
       > Failed 1/216 test programs. 6/3673 subtests failed.
       > make: *** [Makefile:1521: test_dynamic] Error 255
```
