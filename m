From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.fiona: 1.9.4.post1 -> 1.9.5
Date: Tue, 24 Oct 2023 18:33:01 +0000
Message-ID: <262886.c1777806243@nixpkgs.nixlore.dev>
In-Reply-To: <262886@nixpkgs.nixlore.dev>
References: <262886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262886#issuecomment-1777806243
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am not sure to get what you mean.

I am very sorry for confusion. I see, there is no change of source in Fiona. It is good as it is.

But for scikit-misc, there is a change of source from Pypi to GH and I currently see following commit message:
```
python311Packages.scikit-misc: fix build
Changelog: https://github.com/Toblerity/Fiona/releases/tag/1.9.5
```
I suggest to replace `fix build` text with `change package source from Pypi to GitHub` and remove next line `Changelog: ...`.
