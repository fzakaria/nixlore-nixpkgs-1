From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/check: run "checks" in one workflow
Date: Fri, 20 Jun 2025 10:10:06 +0000
Message-ID: <416369.c2990712110@nixpkgs.nixlore.dev>
In-Reply-To: <416369@nixpkgs.nixlore.dev>
References: <416369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416369#issuecomment-2990712110
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the report, will look into this. I'd say it doesn't make sense to run the check cherry-picks workflow on the staging PRs at all.
