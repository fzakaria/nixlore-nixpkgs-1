From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] workflows/check-cherry-picks: post review comments
Date: Fri, 30 May 2025 18:46:21 +0000
Message-ID: <412068.rc2116451495@nixpkgs.nixlore.dev>
In-Reply-To: <412068.rc2116313456@nixpkgs.nixlore.dev>
References: <412068@nixpkgs.nixlore.dev> <412068.rc2116313456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412068#discussion_r2116451495
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/reviews.yml b/.github/workflows/reviews.yml
> @@ -0,0 +1,26 @@
> +name: "Reviews"

> If we don't want more verbose names, maybe we should have more verbose comments instead?

Yes, that probably makes sense. For here, I added the comment you posted to the reviews file already, so that one is good, I think. I'll think about this some more for the other jobs, too - on that other branch, where I need to sort out the naming so that it works well with "Required status checks to pass", in case we eventually want to enable that.
