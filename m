From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/codeowners-v2: only run if github.repository_owner is NixOS
Date: Mon, 13 Jan 2025 17:44:03 +0000
Message-ID: <360286.r2547347632@nixpkgs.nixlore.dev>
In-Reply-To: <360286@nixpkgs.nixlore.dev>
References: <360286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360286#pullrequestreview-2547347632
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> We avoid pinging codeowners in forks should somebody ever set up their own app / token.

I have that set up, but it doesn't cause pings because all the code owners aren't part of my personal test organisation. However, this also means if I want to test it, I need to modify `ci/OWNERS` in the base branch, at which point I can also adjust the base branch by removing the `if` introduced here. So I think this sounds good to me!

> I think we should change the logic for code owner reviews, to always consider all matches and not only the most specific one.

Ohh yes, I also noticed this in the past, that probably should be done.

Reviewed-by: infinisil <infinisil@users.noreply.github.com>
