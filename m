From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: 15 -> 16 for 24.11+
Date: Sun, 04 Aug 2024 11:46:40 +0000
Message-ID: <329611.c2267513284@nixpkgs.nixlore.dev>
In-Reply-To: <329611@nixpkgs.nixlore.dev>
References: <329611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329611#issuecomment-2267513284
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alyssais so qtbase seems to build fine with psqlodbc, is there any reasonable way to test this?

Given how old the psql part is, I agree that we should remove it and use psqlodbc everywhere. Can file a PR later this afternoon for that.
