From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Revert "libfaketime: 0.9.10 -> 0.9.11"
Date: Sat, 07 Jun 2025 22:59:56 +0000
Message-ID: <414065.c2953188449@nixpkgs.nixlore.dev>
In-Reply-To: <414065@nixpkgs.nixlore.dev>
References: <414065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414065#issuecomment-2953188449
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry just for my understanding, isn't unstable the latest branch? What is the difference between unstable and master?

Hydra builds from master and is typically a few days behind (due to the immense size of the build.) Once a package passes Hydra, it gets promoted to one or more channels such as `unstable`.
