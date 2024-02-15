From: "tlvince" <tlvince@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update request: power-profiles-daemon 0.13 -> 0.20
Date: Thu, 15 Feb 2024 11:54:51 +0000
Message-ID: <289019.c1945949562@nixpkgs.nixlore.dev>
In-Reply-To: <289019@nixpkgs.nixlore.dev>
References: <289019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289019#issuecomment-1945949562
X-GitHub-Login: tlvince
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a quick go at updating:

- there's a new build dependency on argparse-manpage, which I [couldn't find packaged](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs%20argparse-manpage&type=code)
- disabling manpages with the meson opt `-Dmanpage=disabled` got further, but the build tests failed
