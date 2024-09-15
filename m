From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dogecoin: restore
Date: Sun, 15 Sep 2024 11:30:20 +0000
Message-ID: <341302.c2351548895@nixpkgs.nixlore.dev>
In-Reply-To: <341302@nixpkgs.nixlore.dev>
References: <341302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341302#issuecomment-2351548895
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My approach with large repositories like this one is to avoid making unnecessary commits whenever possible. Reducing the number of commits is beneficial for processes like `git bisect`, and fewer commits and PRs require less energy to maintain the project, host it, and consume fewer resources overall. I believe we should aim to make each commit as optimal as possible, especially when it's straightforward to do so.

The effort to improve the current PR is minimal, and even though it could be accepted as is, I don't see why the changes couldn't be made directly here. Your comment hasn't convinced me at all and I still don't consider my changes as nitpicks.

That said, I'm not planning to leave the project (see context: #341075) if this gets merged as is, but you can expect less involvement from me and, consequently, more work for other contributors. Thank you!
