From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_18: drop due to upstream EOL
Date: Fri, 18 Apr 2025 14:03:54 +0000
Message-ID: <399426.c2815509619@nixpkgs.nixlore.dev>
In-Reply-To: <399426@nixpkgs.nixlore.dev>
References: <399426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399426#issuecomment-2815509619
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure how to deal with the broken ones, if they can't be fixed before the release freeze, should we mark them as broken or give up on this PR?

Yes, in general if upstream is not being up-to-date with the latest Node versions it means we don't need to care either, so marking as broken is fine.
