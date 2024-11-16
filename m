From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-cloudwatch-agent: init at 1.300049.1
Date: Sat, 16 Nov 2024 19:35:01 +0000
Message-ID: <337212.c2480752437@nixpkgs.nixlore.dev>
In-Reply-To: <337212@nixpkgs.nixlore.dev>
References: <337212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337212#issuecomment-2480752437
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like we're stuck waiting for an aarch64-darwin OfBorg runner again.

Going to bump to 1.300049.1 since it has some important enhancements and bug fixes.

Given that there's no aarch64-darwin tests and I've already tested build on an M2 Mac, we should be good to merge once all of the Linux tests pass.
