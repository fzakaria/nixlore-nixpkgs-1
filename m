From: "eeedean" <eeedean@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lmstudio: 0.2.22 -> 0.2.24
Date: Mon, 27 May 2024 08:51:19 +0000
Message-ID: <314992.c2132986236@nixpkgs.nixlore.dev>
In-Reply-To: <314992@nixpkgs.nixlore.dev>
References: <314992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314992#issuecomment-2132986236
X-GitHub-Login: eeedean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We are very close!

Please do squash the 3 separate Commits [lmstudio: 0.2.22 -> 0.2.24](https://github.com/NixOS/nixpkgs/pull/314992/commits/c502cbd0e883e138f5a0d347c44d01e8ada28679), [lmstudio: 0.2.22 -> 0.2.24](https://github.com/NixOS/nixpkgs/pull/314992/commits/7383fdc95014d71555c4922625086c7b7deda1c8), [lmstudio: 0.2.22 -> 0.2.24](https://github.com/NixOS/nixpkgs/pull/314992/commits/84f31b95858289970ff9a539b23f13135242b848) into a single one. You may and should do these changes in a single commit, because they wouldn't work isolated.

Also ofborg catched one issue: <pre>error: undefined variable 'cig0'</pre>

  you must add a commit first, to fix that
maintainers: add cig0 <https://github.com/NixOS/nixpkgs/pull/310914/commits/f8c7960cf2fadb08749ec90f4bf30baaa188f7c1> should only add your handle to maintainers/maintainer-list.nix <https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix>. Be aware, that this list must be ordered alphabetically, or one of the checks will fail.

---

> While cleaning up this mess, I noticed that the folks at LM Studio changed again the format of the download link for the Mac version, removing the revision identifier:
>
> From https://github.com/NixOS/nixpkgs/pull/310914/files#diff-5932e72431b8e295a889e7c4defdd8aa02221a7f1103665b696e3b344dea3fb9L13 to `https://releases.lmstudio.ai/mac/arm64/0.2.24/latest/LM-Studio-0.2.24-arm64.dmg`.
>
> We no longer need to add the new variable (until they change the URL again, I guess!).

As the `latest` in the URL does rub me a little wrong, I'll write to lmstudio again, just to be sure, that this link actually will last.
