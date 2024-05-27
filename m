From: "cig0" <cig0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lmstudio: 0.2.22 -> 0.2.23
Date: Mon, 27 May 2024 02:41:26 +0000
Message-ID: <310914.c2132543722@nixpkgs.nixlore.dev>
In-Reply-To: <310914@nixpkgs.nixlore.dev>
References: <310914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310914#issuecomment-2132543722
X-GitHub-Login: cig0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @eeedean I've been busy; I'm looking to push the changes today
> 
> Did not mean to be pushy. Just love to close stuff and saw you commiting.
> 
> Anyway: Thanks for your cooperation. Looking forward!

Oh, no, no, far from that! I was letting you know!

While cleaning up this mess, I noticed that the folks at LM Studio changed again the format of the download link for the Mac version, removing the revision identifier:

From https://github.com/NixOS/nixpkgs/pull/310914/files#diff-5932e72431b8e295a889e7c4defdd8aa02221a7f1103665b696e3b344dea3fb9L13 to `https://releases.lmstudio.ai/mac/arm64/0.2.24/latest/LM-Studio-0.2.24-arm64.dmg`.

We no longer need to add the new variable (until they change the URL again, I guess!).

In any case, I'll prepare the new PR and wait for your comments.

Thanks!
