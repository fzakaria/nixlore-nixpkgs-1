From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zen-browser: init at 1.0.1-a.22
Date: Fri, 29 Nov 2024 17:36:03 +0000
Message-ID: <347222.r2470357995@nixpkgs.nixlore.dev>
In-Reply-To: <347222@nixpkgs.nixlore.dev>
References: <347222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347222#pullrequestreview-2470357995
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> Is there any reason it's not merged yet?

New browser forks are putting at lot more load on our build infra since they are typically leaf packages with many dependencies and long build times. In the past, we accepted forks that died only a few months later. We should thus consider carefully which browser forks we accept in nixpkgs.

In this case, however, I do think the folks working on zen-browser are bringing some unique feature to the table and as of now I do believe their efforts are not going to stall. I tested the browser and the code looks fine enough.

That being said, I would prefer if we could at least wait until zen-browser is out of alpha and has a proven track record of upgrading to newer firefox releases. For instance, the latest 1.0.1-a.22 reverted back to Firefox 132 and the state of 1.0.1-a.19.

Reviewed-by: fpletz <fpletz@users.noreply.github.com>
