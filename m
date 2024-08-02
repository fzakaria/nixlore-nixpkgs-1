From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nuget-to-nix silently fails, making updating dotnet packages impossible
Date: Fri, 02 Aug 2024 13:57:41 +0000
Message-ID: <331648.c2265460801@nixpkgs.nixlore.dev>
In-Reply-To: <331648@nixpkgs.nixlore.dev>
References: <331648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331648#issuecomment-2265460801
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just asked because I don't see `Writing lockfile` anywhere in the code.

Oh... it looks like the PR mentioned above removed this line
https://github.com/NixOS/nixpkgs/pull/327651/files#diff-65a0ad17dfac5f83c898e0233b5825c2c9c8ab3da2589ae6ec04f465ba9590c7L100

So I guess that the issue wasn't related to the PR.

I assumed the culprit was that PR, since it was what touched the file last. The PR's probably fine, then

It looks like the branch I was testing on somehow didn't get rebased on the latest master. (I thought I did).

---
Now I tried running this with the current master branch on my laptop and it worked fine.

I'll do some more experimenting, but probably this issue is a false-alert.
