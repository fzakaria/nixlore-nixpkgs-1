From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.optree: 0.14.1 -> 0.16.0
Date: Fri, 11 Jul 2025 09:12:44 +0000
Message-ID: <424084.c3061416227@nixpkgs.nixlore.dev>
In-Reply-To: <424084@nixpkgs.nixlore.dev>
References: <424084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424084#issuecomment-3061416227
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why is my bot still getting first time contribution labels?! It's got several merged PRs at this point.

I assume that's because of a misconfiguration of the git author settings. Aka the created commits can't be matched up with the bot's github account. I assume the email must match for that to happen (?). Maybe you can use the respective github-no-reply-email (each user has one for that purpose, IIRC) for the bot to commit with?
