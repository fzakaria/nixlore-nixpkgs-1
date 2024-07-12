From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tribler Unstable ModuleNotFoundError: No module named 'PyQt5.sip'
Date: Fri, 12 Jul 2024 15:08:29 +0000
Message-ID: <325282.c2225793544@nixpkgs.nixlore.dev>
In-Reply-To: <325282@nixpkgs.nixlore.dev>
References: <325282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325282#issuecomment-2225793544
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> error: pony-0.7.17 not supported for interpreter python3.12

The right way to test is to clone master repo. And do:

> nix build .#tribler

Which is certainly building:

![image](https://github.com/user-attachments/assets/16a28eef-4a12-4def-a773-cbef7682284e)

Your system configuration isn't using `master`, eventually it reaches `unstable`, etc.

Track here:
https://nixpk.gs/pr-tracker.html?pr=325297
