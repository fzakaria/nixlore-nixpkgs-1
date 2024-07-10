From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomacs: 3.17.2295 -> 3.19.0
Date: Wed, 10 Jul 2024 06:03:50 +0000
Message-ID: <325977.c2219630960@nixpkgs.nixlore.dev>
In-Reply-To: <325977@nixpkgs.nixlore.dev>
References: <325977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325977#issuecomment-2219630960
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For x86_64-linux, seems to work fine:

Result of `nixpkgs-review pr 325977` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- nomacs
- nomacs.man

Also tried starting it and viewing a few images. Didn't test any other functionality. Let's wait a bit for darwin since we've seen it break before and I don't have a way to verify darwin functionality.
