From: "renesat" <renesat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] datalad: 1.2.1 -> 1.2.2, add missing runtime dependency, remove obsolete substitution, add maintainer
Date: Sat, 26 Jul 2025 20:52:13 +0000
Message-ID: <387986.c3123373485@nixpkgs.nixlore.dev>
In-Reply-To: <387986@nixpkgs.nixlore.dev>
References: <387986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387986#issuecomment-3123373485
X-GitHub-Login: renesat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I look into reactivating some

Is it not working yet?

> Or was there a reason to exclude git-annex from the dependencies?

I've been thinking about, and I think it's not possible that you don't need to add `git-annex` as a dependency. This will make it easier to use your own versions (for example, local ones). It would be strange to add `git` too. If you need it for tests, then add it to 'nativeCheckInputs'.
