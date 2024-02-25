From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbd: init at 1.37
Date: Sun, 25 Feb 2024 04:39:25 +0000
Message-ID: <290280.c1962810922@nixpkgs.nixlore.dev>
In-Reply-To: <290280@nixpkgs.nixlore.dev>
References: <290280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290280#issuecomment-1962810922
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you also have a PR for https://github.com/NixOS/nixpkgs/pull/288104 which seems to be a slightly modified version of sbd in this PR. not sure why both are necessary. [edit] or any, there seem to be many ways to create encrypted connections between machines these days -- heck, can even just run ssh as a non-root user.
