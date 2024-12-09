From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] marktext: build from source
Date: Mon, 09 Dec 2024 03:01:51 +0000
Message-ID: <354253.c2526705120@nixpkgs.nixlore.dev>
In-Reply-To: <354253@nixpkgs.nixlore.dev>
References: <354253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354253#issuecomment-2526705120
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The only bug I noticed is when closing window with "Don't Save", the program freezes and there is a segmentation fault. Asking others if they have the same problem.

Same:
```
[307182:1209/040122.597120:ERROR:browser_main_loop.cc(279)] GLib-GObject: ../gobject/gsignal.c:2684: instance '0x1d34001203c0' has no handler with id '3748'
fish: Job 1, '/nix/store/rnjbipxljm2g1h45z5z3…' terminated by signal SIGSEGV (Address boundary error)
```
