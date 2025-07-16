From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/PULL_REQUEST_TEMPLATE: split into two sections
Date: Wed, 16 Jul 2025 15:10:08 +0000
Message-ID: <425516.r3025493344@nixpkgs.nixlore.dev>
In-Reply-To: <425516@nixpkgs.nixlore.dev>
References: <425516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425516#pullrequestreview-3025493344
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While I agree with the direction of making a few things stand out more... one big problem of this template is *that it is already way too long*.

And this PR is a net-plus of 13 lines. Nobody reads through this right now, and even fewer people will read through it afterwards.

We should really cut down and remove stuff. Focus on the most important points, not throw a huge amount of "potentially relevant" stuff there.
