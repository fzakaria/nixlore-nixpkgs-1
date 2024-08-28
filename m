From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uiua: 0.12.2 -> 0.12.3
Date: Wed, 28 Aug 2024 09:44:43 +0000
Message-ID: <337861.r2265730084@nixpkgs.nixlore.dev>
In-Reply-To: <337861@nixpkgs.nixlore.dev>
References: <337861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337861#pullrequestreview-2265730084
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> @Defelo We should probably take out the custom update script and just instruct maintainers to bump the extension manually. It's causing more problems than it's fixing. (e.g. there's only one commit instead of two)

It does make sense that there is only one commit for this IMO, as this is supposed to be updated simultaneously. If we had two, there would be one of those that is in a state that we have decided (IIRC) shouldn't exist (for the sake of vscode users), where uiua is ahead of the vscode extension.

Feel free to ping me on these when you have reviewed them, I'll try to make sure to look out so you don't have to be blocked by the mergebot not working.

---

Also LMK if any of you are on darwin and can make sure to run passthrough tests there as well as part of your review.

Reviewed-by: cafkafk <cafkafk@users.noreply.github.com>
