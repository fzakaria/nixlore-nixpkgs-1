From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lutgen: 0.12.1 -> 1.0.0
Date: Thu, 03 Jul 2025 19:15:12 +0000
Message-ID: <420112.c3033354829@nixpkgs.nixlore.dev>
In-Reply-To: <420112@nixpkgs.nixlore.dev>
References: <420112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420112#issuecomment-3033354829
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see what you mean. That's not what is meant by this checkbox. When you click on the linked part in "package tests", it leads you here: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests

You can see that this is only about "passthru tests", not the `checkPhase`. The `checkPhase` is considered part of the build, so when you check the "Build on x86_64-linux" box, that's included in here.

Testing the binary manually has a separate checkbox further down, that you already checked.
