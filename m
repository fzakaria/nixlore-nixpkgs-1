From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] k3s_1_28: 1.28.11+k3s2 -> 1.28.12+k3s1
Date: Fri, 16 Aug 2024 12:42:01 +0000
Message-ID: <334630.c2293441033@nixpkgs.nixlore.dev>
In-Reply-To: <334630@nixpkgs.nixlore.dev>
References: <334630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334630#issuecomment-2293441033
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Before back-porting it's necessary to back-port the PRs that adds the tests.

I'm not sure how much do we want to backport on second thought. Would it make sense to only backport version information and hashes similar to https://github.com/NixOS/nixpkgs/pull/335107?
