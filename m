From: "s0me1newithhand7s" <s0me1newithhand7s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: github-desktop: cannot find vscode installation
Date: Mon, 19 Aug 2024 05:06:49 +0000
Message-ID: <334253.c2295678778@nixpkgs.nixlore.dev>
In-Reply-To: <334253@nixpkgs.nixlore.dev>
References: <334253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334253#issuecomment-2295678778
X-GitHub-Login: s0me1newithhand7s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://github.com/shiftkey/desktop/blob/3d20d0dc269186e067f1846cb3df1eed314f66d4/app/src/lib/editors/linux.ts#L41-L48
> 
> It seems to find editors in hard-coded paths? This should not find installations in /nix/store then.

yep, maybe a PR with Nixified path will help?
