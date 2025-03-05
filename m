From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_code-cursor_0.45.11_=E2=86=92_0.46.8?=
Date: Wed, 05 Mar 2025 19:39:12 +0000
Message-ID: <386176.c2701895180@nixpkgs.nixlore.dev>
In-Reply-To: <386176@nixpkgs.nixlore.dev>
References: <386176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386176#issuecomment-2701895180
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried an update today and we can't get past 0.45.14. The problem is they've changed the route we've used for downloads. (We had to reverse-engineer access to the downloads and new release discovery).

I've sent an email into support to see if I can regain access to what we need. Until then, we won't be able to update.

P.S. Apparently, they're still using todesktop.com and [just generated a new cert](https://www.reddit.com/r/cursor/comments/1iyjiwo/has_there_been_a_recent_change_in_ownership_of/). That probably changed the UID in the todesktop download URL.
