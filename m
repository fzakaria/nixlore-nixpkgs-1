From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] uhd: fix python api feature
Date: Tue, 30 Apr 2024 13:30:11 +0000
Message-ID: <307435.c2085342236@nixpkgs.nixlore.dev>
In-Reply-To: <307435@nixpkgs.nixlore.dev>
References: <307435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307435#issuecomment-2085342236
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It builds fine, yet it still fails on installing the python module.

Haha I haven't noticed these errors! Thanks for pointing them out. Certainly this is not ideal, but I'm not sure I understand if you are lacking any files in the `result/` - I found many Python files there, with a similar layout to [the files found on the debian package](https://packages.debian.org/bookworm/amd64/python3-uhd/filelist).

I'm trying to think of a way to fix those errors in the meantime.
