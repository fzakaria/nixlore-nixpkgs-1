From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: i3lock{,-color}: fails to unlock with pam_warn
Date: Sat, 26 Apr 2025 20:26:51 +0000
Message-ID: <401891.c2832596194@nixpkgs.nixlore.dev>
In-Reply-To: <401891@nixpkgs.nixlore.dev>
References: <401891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401891#issuecomment-2832596194
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mea culpa! I'm surprised to learn people are using something as system-integrated as locking software on NixOS without setting a NixOS option for it (what, are you just dropping them in `environment.systemPackages`?), but I'm not opposed to reverting [these five lines](https://github.com/NixOS/nixpkgs/pull/399051/files#diff-a978e1441b38e12f4d684ab4f8cf2f1cbf5836629de4d41e30d0d5335adcde2eL2301-R2312).
