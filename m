From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pbxproj: init at 4.2.1
Date: Fri, 16 Aug 2024 20:49:40 +0000
Message-ID: <335001.c2294227754@nixpkgs.nixlore.dev>
In-Reply-To: <335001@nixpkgs.nixlore.dev>
References: <335001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335001#issuecomment-2294227754
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ilaumjd you could have kept it in same PR. Separate PR's is also fine. but now, in this PR  you will need to remove unnecessary commits.

there are many ways of achieving this, maybe simplest is to do `git reset` to commit before your changes and them re do commit
