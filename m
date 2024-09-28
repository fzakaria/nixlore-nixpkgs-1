From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] symlinkJoin: ability to strip prefix from tree
Date: Sat, 28 Sep 2024 18:58:21 +0000
Message-ID: <345127.r2335391081@nixpkgs.nixlore.dev>
In-Reply-To: <345127@nixpkgs.nixlore.dev>
References: <345127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345127#pullrequestreview-2335391081
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for your contribution, Yaroslav (@CertainLach).

I'm requesting changes for three things.

1. Documentation of the new behavior.
2. Tests of the facility.
3. Good errors from the new assert.

Of these, I care the most about the tests. 🙂 

I appreciate the research you did to motivate adding this new functionality to symlinkJoin.
