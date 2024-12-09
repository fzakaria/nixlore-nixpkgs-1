From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-runner: fix wrong path in the config file
Date: Mon, 09 Dec 2024 15:14:06 +0000
Message-ID: <363599.c2528294533@nixpkgs.nixlore.dev>
In-Reply-To: <363599@nixpkgs.nixlore.dev>
References: <363599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363599#issuecomment-2528294533
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, sorry, I broke this in 42d69ab59a80edf0c79b112f7a9b6dd86858c2cd.

Any idea why `passthru.tests.smoke-test = nixosTests.github-runner` doesn't catch this?
