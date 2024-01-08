From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dayon: make deterministic and clean up
Date: Mon, 08 Jan 2024 13:34:24 +0000
Message-ID: <278532.c1881017680@nixpkgs.nixlore.dev>
In-Reply-To: <278532@nixpkgs.nixlore.dev>
References: <278532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278532#issuecomment-1881017680
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Changes:
> > 
> > * use finalAttrs instead of rec
> > * use canonicalize-jars-hook (related issue:  [Tracking issue: non-deterministic java apps #278518](https://github.com/NixOS/nixpkgs/issues/278518))
> > * manually install .desktop files, because the icon paths were broken
> > * add meta.mainProgram
> 
> IMHO, this should be in the commit message body.

Good idea. I never really used commit message bodies previously, maybe it's time to start
