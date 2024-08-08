From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hare: use _experimental-update-script-combinators
Date: Thu, 08 Aug 2024 19:49:12 +0000
Message-ID: <333278.r2228729751@nixpkgs.nixlore.dev>
In-Reply-To: <333278@nixpkgs.nixlore.dev>
References: <333278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333278#pullrequestreview-2228729751
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see comment above
keep in mind the bot will try to update the packages anyway even if you remove the update script, you still need that comment.

also maybe we should `assert` that the versions are the same or somehow compatible? or add a test to verify?
