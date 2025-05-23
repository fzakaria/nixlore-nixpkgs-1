From: "betaboon" <betaboon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nerd-font-patcher: 3.3.0 -> 3.4.0
Date: Fri, 23 May 2025 08:22:42 +0000
Message-ID: <409580.c2903671914@nixpkgs.nixlore.dev>
In-Reply-To: <409580@nixpkgs.nixlore.dev>
References: <409580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409580#issuecomment-2903671914
X-GitHub-Login: betaboon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

heya. this doesn't seem to work as expected.

the following upstream commit introduced a change that breaks one of our  `postPatch` statements:
https://github.com/ryanoasis/nerd-fonts/commit/34a14990b042c90b3ff90871bc1d3f3978130acc

for me this leads to the following error during patching:
```
> Nerd Fonts Patcher v3.4.0 (4.20.3) (ff 20230101)
> CRITICAL: FontnameParser module missing (bin/scripts/name_parser/Fontname*), specify --makegroups 0
```
