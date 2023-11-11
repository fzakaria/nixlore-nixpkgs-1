From: "graham33" <graham33@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.ring-doorbell: 0.7.7 -> 0.8.0
Date: Sat, 11 Nov 2023 16:16:06 +0000
Message-ID: <266874.r1726083238@nixpkgs.nixlore.dev>
In-Reply-To: <266874@nixpkgs.nixlore.dev>
References: <266874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266874#pullrequestreview-1726083238
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's possible this is a breaking change for Home Assistant: https://github.com/tchellomello/python-ring-doorbell/releases/tag/0.8.0

Add custom exceptions and encapsulate oauth error handling by @sdb9696 in https://github.com/tchellomello/python-ring-doorbell/pull/304
This is a breaking change as consumers who currently handle oauth exceptions directly will need to handle the new exceptions instead

Unfortunately I no longer have Ring doorbells so I can't test it.
