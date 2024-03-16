From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc: fix and simplify stylesheets for the manuals, fix nrd bug
Date: Sat, 16 Mar 2024 18:49:25 +0000
Message-ID: <295847.r1941296310@nixpkgs.nixlore.dev>
In-Reply-To: <295847@nixpkgs.nixlore.dev>
References: <295847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295847#pullrequestreview-1941296310
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Everything I mentioned above has been addressed, however I spotted a new problem: The options page has odd left/right margins:

![image](https://github.com/NixOS/nixpkgs/assets/20525370/c2b402bd-f89f-4a52-ba03-c52a5775e64d)

The empty space on the right is only visible if I scroll. Seems better on smaller screens.

If you have the time to fix this that would be great, but otherwise I can also merge already :)

Reviewed-by: infinisil <infinisil@users.noreply.github.com>
