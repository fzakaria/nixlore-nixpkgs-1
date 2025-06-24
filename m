From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [release-25.05] xen: 4.19.1 -> 4.19.2
Date: Tue, 24 Jun 2025 14:22:16 +0000
Message-ID: <406036.c3000712068@nixpkgs.nixlore.dev>
In-Reply-To: <406036@nixpkgs.nixlore.dev>
References: <406036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406036#issuecomment-3000712068
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't know what to tell you. 4.19.2 won't be going to `master`.

That's precisely what the review is telling you:

> Occasionally, it is not possible to cherry-pick exactly the same patch. This most frequently happens when resolving merge conflicts while cherry-picking or **when updating minor versions of packages which have already advanced to the next major on unstable**. If you need to merge this PR despite the warnings, **please [dismiss](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/reviewing-changes-in-pull-requests/dismissing-a-pull-request-review)** this review.
