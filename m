From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Chicken: fix env vars
Date: Thu, 12 Sep 2024 12:11:41 +0000
Message-ID: <341237.r2300091184@nixpkgs.nixlore.dev>
In-Reply-To: <341237@nixpkgs.nixlore.dev>
References: <341237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341237#pullrequestreview-2300091184
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A couple of general things:

- merge commit should be removed
- commit message should contain a bit more detail about what's changing

In theory this is a breaking change because it will stop someone from fully overriding `CHICKEN_REPOSITORY_PATH`.  However, as long as you can prefix to it, that's probably not a serious concern.
