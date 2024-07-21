From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argc: 1.14.0 -> 1.19.0
Date: Sun, 21 Jul 2024 16:53:58 +0000
Message-ID: <324665.c2241711311@nixpkgs.nixlore.dev>
In-Reply-To: <324665@nixpkgs.nixlore.dev>
References: <324665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324665#issuecomment-2241711311
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I verified that the `1.15.0` already contains the change that breaks our execution of the same tests.

The test case was changed in sigoden/argc#295, the PR that adds the `argc build` support, and the failing part is related to the `argc build`.

Considering this, it is not some changes from the upstream or us that break the test -- it fails from the beginning.

> What can we do to push this forward?

Let's post it under the [PRs in distress](https://discourse.nixos.org/t/prs-in-distress/3604) NixOS Discourse topic. I hope someone can help out after seeing that.
