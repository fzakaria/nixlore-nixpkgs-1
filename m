From: "genga898" <genga898@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.neurokit2: init at 0.2.10 and python312Packages.biosppy: init at 2.2.2
Date: Wed, 08 Jan 2025 08:23:13 +0000
Message-ID: <371449.c2577036376@nixpkgs.nixlore.dev>
In-Reply-To: <371449@nixpkgs.nixlore.dev>
References: <371449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371449#issuecomment-2577036376
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Typo in PR title: should be `neurokit2`.
> 
> After addressing these remaining issues, lease rewrite your commits so that one addresses biosppy and one addresses neurokit2.
> 
> I think it should be possible to enable the neurokit2 tests, potentially disabling one if it's hanging, although `mne` is broken right now; see #370107.

I got the tests to work by disabling the failing ones and the one that was causing it to get stuck, the one's that pass do not meet the 50% mark, only at 22% meaning the build still fails
