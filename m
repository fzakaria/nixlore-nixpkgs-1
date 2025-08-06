From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] open-policy-agent: fix opa 1.6.0 build on darwin
Date: Wed, 06 Aug 2025 09:44:58 +0000
Message-ID: <423747.r3091749130@nixpkgs.nixlore.dev>
In-Reply-To: <423747@nixpkgs.nixlore.dev>
References: <423747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423747#pullrequestreview-3091749130
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`__darwinAllowLocalNetworking = true;`

is probably the correct fix in this case since the error mentions local addresses.

Also if you could rebase rather than using merge commits that'd be ideal, it makes the PR easier to review.

Thanks
