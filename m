From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea: 1.22.1 -> 1.22.2
Date: Tue, 10 Sep 2024 15:21:44 +0000
Message-ID: <339891.c2341238603@nixpkgs.nixlore.dev>
In-Reply-To: <339891@nixpkgs.nixlore.dev>
References: <339891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339891#issuecomment-2341238603
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's important to be careful with hash collisions, not only from a reproducibility, but also a security perspective.

That being said, there's probably not much we can do here and it's probably safe to assume some error on the first build.

We should keep an eye on the frontend build of Gitea and make sure to preserve store paths when encountering further hash collisions.

Sorry for not getting back earlier, today was a busy day. Will test-deploy this now on my own instance and then merge.
