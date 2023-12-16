From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warzone2100: 4.4.1 -> 4.4.2
Date: Sat, 16 Dec 2023 20:23:13 +0000
Message-ID: <273734.c1858923243@nixpkgs.nixlore.dev>
In-Reply-To: <273734@nixpkgs.nixlore.dev>
References: <273734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273734#issuecomment-1858923243
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MikHulk I see from the log that you are building version 4.4.1, which was shortly affected by [this problem](https://github.com/NixOS/nixpkgs/pull/272701#issuecomment-1850364885). Updating nixpkgs to a revision that includes #273585 should fix the issue.
