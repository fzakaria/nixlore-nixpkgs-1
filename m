From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github/PULL_REQUEST_TEMPLATE: re-think PR testing
Date: Mon, 02 Dec 2024 16:28:12 +0000
Message-ID: <353578.r2473184905@nixpkgs.nixlore.dev>
In-Reply-To: <353578@nixpkgs.nixlore.dev>
References: <353578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353578#pullrequestreview-2473184905
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I agree it's an intimidating amount of information to process for contributors, but I also agree it's always worth raising QA standards, and we have to balance who is going to carry the cost of that.

Eventually most of that should be checked in CI and the relevant instructions conveyed via error messages on-demand.

What is currently described as manual tests can naturally expressed as integration tests. Of course that's even more stuff for contributors to learn, but building patterns and infrastructure can help, and as opposed to these last-minute instructions we can teach these skills in dedicated tutorials that can take arbitrary space.

Reviewed-by: fricklerhandwerk <fricklerhandwerk@users.noreply.github.com>
