From: "Trundle" <Trundle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulumi: 3.72.2 -> 3.89.0
Date: Tue, 24 Oct 2023 15:29:03 +0000
Message-ID: <263085.r1695169453@nixpkgs.nixlore.dev>
In-Reply-To: <263085@nixpkgs.nixlore.dev>
References: <263085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263085#pullrequestreview-1695169453
X-GitHub-Login: Trundle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for doing this! It's been on my list for a while, but I haven't had the time to look into the test failures, so this is much appreciated.

Python stacks are broken with the changes, but it can be easily fixed.

Pulumi also emits a bit of warnings now with how our `pulumi.withPackages` works (`warning: using pulumi-resource-random from $PATH`), but from a quick glance, there doesn't seem much we can do about it (except patching it away, which doesn't sound like the smartest thing to do).
