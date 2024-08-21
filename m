From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chicago95: init at 3.0.1
Date: Wed, 21 Aug 2024 08:12:53 +0000
Message-ID: <335968.c2301431179@nixpkgs.nixlore.dev>
In-Reply-To: <335968@nixpkgs.nixlore.dev>
References: <335968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335968#issuecomment-2301431179
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM!

Yes, it still holds. Each logical unit changes must be made in separate commits.
So, in the case of more complex PRs where it's likely to touch multiple part (and so separate commits), the diffs can be reviewed per commit.
