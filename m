From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql.withPackages.pg_config: fix paths
Date: Fri, 27 Jun 2025 15:42:41 +0000
Message-ID: <419486.c3013498458@nixpkgs.nixlore.dev>
In-Reply-To: <419486@nixpkgs.nixlore.dev>
References: <419486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419486#issuecomment-3013498458
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So my initial reaction was plain surprise because it was in my list of tabs with things to review (I kinda monitor GH notifications, so it doesn't mean people pinging me to get prioritize something doesn't get lost entirely).

Now, there was an approval in the original PR from me, yes. However this was before the removal of the CMake flags got reverted and I questioned whether we should take this approach because we don't even get rid of the hacks in omnigres. I know that you were working on a follow-up, but I didn't know about the state after that, so in my mind this was back to "in review".

I agree that this is absolutely up for interpretation here, but for me the takeaway is that an up-front comment would be nice if a PR had a bit of back-and-forth (and code-cycles after that).

Anyways, given that nixpkgs-review is fully green and the change looks good in total, there's nothing else actionable here.

Despite this, thanks for this patch in the first place.
