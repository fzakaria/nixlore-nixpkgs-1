From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zef: 0.21.0 -> 0.21.1
Date: Tue, 12 Dec 2023 09:24:00 +0000
Message-ID: <273322.c1851617668@nixpkgs.nixlore.dev>
In-Reply-To: <273322@nixpkgs.nixlore.dev>
References: <273322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273322#issuecomment-1851617668
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not concerned about these code changes, they seem fine, and it's great that nixpkgs is receiving improvements and work like this.

But I'm a little bit uncomfortable on how they were applied:

- An additional commit was added to an automated package bump without any mention in the PR title or description
- The commit description was not accurate
- It was self-merged a couple of hours after being pushed
