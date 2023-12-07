From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitcoin: 25.1 -> 26.0
Date: Thu, 07 Dec 2023 21:19:46 +0000
Message-ID: <272548.c1846129028@nixpkgs.nixlore.dev>
In-Reply-To: <272548@nixpkgs.nixlore.dev>
References: <272548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272548#issuecomment-1846129028
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hope to fix darwin builds with #272716. Might make sense to get that in first and backported?

There still another issue with tests failing on darwin as can be seen here: https://logs.ofborg.org/?key=nixos/nixpkgs.272548&attempt_id=8f5f1aaa-a3f7-4292-a194-57f85c49959a

However it is true that https://github.com/NixOS/nixpkgs/pull/272716 fixes one issue on x86_64-darwin so I am going to merge and backport.
