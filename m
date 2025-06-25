From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/labels: label stale issues
Date: Wed, 25 Jun 2025 13:38:53 +0000
Message-ID: <419878.c3004820050@nixpkgs.nixlore.dev>
In-Reply-To: <419878@nixpkgs.nixlore.dev>
References: <419878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419878#issuecomment-3004820050
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I also have permissions to create the label IIRC, if that can reduce the permissions required by CI.

I'm not sure what you mean. The nixpkgs-ci app needs the issues privilege, otherwise... it *can't operate on issues*. Which is the point of this PR - marking *issues* as stale, too. We currently only do PRs via this action.
