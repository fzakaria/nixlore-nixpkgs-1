From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchFromGitHub: use the API tarball endpoint for `private`
Date: Wed, 15 Jan 2025 19:58:16 +0000
Message-ID: <321484.r2553770815@nixpkgs.nixlore.dev>
In-Reply-To: <321484@nixpkgs.nixlore.dev>
References: <321484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321484#pullrequestreview-2553770815
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I tested both the private repository case and also the public repository case. Everything worked nicely with this PR, and I experienced the symptoms of #321481 when I tried them again on master. This is a nice upgrade for the `private` usecase.

I plan on merging this today unless there are objections from the others on the PR.

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>
