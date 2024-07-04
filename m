From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {gcal,git-cola}: set meta.mainProgram
Date: Thu, 04 Jul 2024 15:07:05 +0000
Message-ID: <324569.c2209199429@nixpkgs.nixlore.dev>
In-Reply-To: <324569@nixpkgs.nixlore.dev>
References: <324569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324569#issuecomment-2209199429
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> We can drop both. I think they are leftover artifacts from the Marvin review bot.

I personally think they are pretty useful for me as a commiter to find PRs that have been approved but stale for a while, or have a urgency to get merged.

If a PR has been ready but stale for a while, the tag can be used to indicate it needs attention. 

(We do have `approvals: x` but still `needs_merger` is pretty useful)
