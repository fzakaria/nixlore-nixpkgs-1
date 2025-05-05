From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests/openssh: write a test for CVE-2025-32728
Date: Mon, 05 May 2025 06:19:50 +0000
Message-ID: <401589.c2850014644@nixpkgs.nixlore.dev>
In-Reply-To: <401589@nixpkgs.nixlore.dev>
References: <401589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401589#issuecomment-2850014644
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> we don't want to add Hydra failures

The curse of trying to write failing tests for a security important feature before writing the feature and making them pass. 😀 Anyway, that was the logic, but yeah I can see how that would cause problems in our particular workflow.

> PR this to -next

Will do, I'm easy with it though and it'll eventually make its way to master. There is no rush, we'll get it in there.
