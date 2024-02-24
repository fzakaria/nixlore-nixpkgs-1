From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [23.11] logseq 0.9.20 -> 0.10.6
Date: Sat, 24 Feb 2024 19:50:09 +0000
Message-ID: <285583.r1899559789@nixpkgs.nixlore.dev>
In-Reply-To: <285583@nixpkgs.nixlore.dev>
References: <285583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285583#pullrequestreview-1899559789
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Change looks good

I downgraded the package to the versions of NixOS 23.05 (0.9.6) and updated to 23.11 version (0.9.20) and at the end to version from this PR (0.10.6). I did a re-index and restart every time and did not notice any issue.

I used a graph that i had used with 0.10.6 before, so the test might not be 100% accurate.

Keep in mind that this software is [known for loosing data](https://www.reddit.com/r/logseq/comments/18xbf6n/logseq_data_loss_concerns/) (especially with their sync), so i recommend to create a backup before updating and check if changed are saved to file after an update! (i did not have any data loss so far; using syncthing for sync)

Reviewed-by: davidak <davidak@users.noreply.github.com>
