From: "ZetaArashi" <ZetaArashi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: floorp: floorp sometimes crashes when navigating youtube
Date: Thu, 10 Jul 2025 09:04:13 +0000
Message-ID: <418473.c3056446951@nixpkgs.nixlore.dev>
In-Reply-To: <418473@nixpkgs.nixlore.dev>
References: <418473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418473#issuecomment-3056446951
X-GitHub-Login: ZetaArashi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just updated my system (incl Floorp) for the first time in a month earlier today, and this issue has surfaced for me as well. Primarily but not exclusively on YouTube.

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.4-zen2, NixOS, 25.11 (Xantusia), 25.11.20250708.9807714`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/bgl6ldj5ihbwcq8p42z3a0qzgqafgk2b-source`
 
Can confirm does not happen with any other browser, is extension and DE independent in my case. I'm not sure what LTO is or how to disable it, but would be happy to try it if someone tells me how.

And now with the bug reported, time to figure out a different browser to use, I guess.
