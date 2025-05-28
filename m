From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] ci/check-cherry-picks: fail without proper cherry-pick
Date: Wed, 28 May 2025 15:35:39 +0000
Message-ID: <411709.c2916787523@nixpkgs.nixlore.dev>
In-Reply-To: <411709@nixpkgs.nixlore.dev>
References: <411709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411709#issuecomment-2916787523
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> maybe we actually want a comment instead of a failure?

I can see some obvious benefits to that approach. There are so many fewer clicks to read the PR body page (it's where the merge button is!) that information surfaced there is higher value by that fact alone. Add on the ability to link, have informative text, and be interactive and the value rises even higher.

The failure case, in my mind, ought to be "DO NOT MERGE THIS PR" if it's surfaced in that way. Such cases might exist, but none are coming to mind.
