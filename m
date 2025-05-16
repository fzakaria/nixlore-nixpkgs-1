From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval/compare: manage the "by: package-maintainer" label
Date: Fri, 16 May 2025 19:29:59 +0000
Message-ID: <407465.c2887522070@nixpkgs.nixlore.dev>
In-Reply-To: <407465@nixpkgs.nixlore.dev>
References: <407465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407465#issuecomment-2887522070
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If the author is the **only** maintainer to be pinged in this PR we add the label

I disagree -- I'd moreso argue that this should be added if the author is *a* maintainer of the package changed, since it's still accurate even if a package has multiple maintainers.

Let me look at how OfBorg does it though, for posterity, as it's still adding them (just very, very slowly).
