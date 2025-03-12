From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libharu: 2.4.4 -> 2.4.5
Date: Wed, 12 Mar 2025 12:49:50 +0000
Message-ID: <389078.r2678366287@nixpkgs.nixlore.dev>
In-Reply-To: <389078@nixpkgs.nixlore.dev>
References: <389078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389078#pullrequestreview-2678366287
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

```
> no configure script, doing nothing
       > Running phase: buildPhase
       > Warning: Cache directories could not be created: Operation not permitted;
       > disabling cache
       > Hint: Make sure the directory /homeless-shelter/.cache/dune/db/temp can be
       > created
       > Read 24 sample input sentences and 11 error messages.
       > Read 24 sample input sentences and 11 error messages.
       > Read 33 sample input sentences and 33 error messages.
       > Read 33 sample input sentences and 33 error messages.
       > Read 127 sample input sentences and 74 error messages.
       > Read 127 sample input sentences and 74 error messages.
       > Read 24 sample input sentences and 11 error messages.
       > Read 24 sample input sentences and 24 error messages.
       > Read 33 sample input sentences and 33 error messages.
       > Read 33 sample input sentences and 33 error messages.
       > Read 127 sample input sentences and 74 error messages.
       > Read 127 sample input sentences and 127 error messages.
       > File "src/scripting/dune", lines 29-32, characters 0-67:
       > 29 | (rule
       > 30 |  (action
       > 31 |   (with-stdout-to doc.mld_part
       > 32 |    (run ./doc.exe))))
       > Fatal error: exception Out of memory
       >
       For full logs, run 'nix log /nix/store/ir7p9f0vas1y4ygyill0yb6hnav6473i-acgtk-2.1.0.drv'.
```
