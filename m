From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termshot: use finalAttrs pattern
Date: Sun, 16 Mar 2025 17:34:31 +0000
Message-ID: <390438.r2688754248@nixpkgs.nixlore.dev>
In-Reply-To: <390438@nixpkgs.nixlore.dev>
References: <390438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390438#pullrequestreview-2688754248
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

At this point, there should be a treewide change migrating these to finalAttrs. Should be done in smaller batches though, for easier review, like moving the packages you maintain to finalAttrs or in a batch of 10-15.

Reviewed-by: JohnRTitor <JohnRTitor@users.noreply.github.com>
