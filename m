From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stats: build from source
Date: Sat, 10 Aug 2024 16:20:06 +0000
Message-ID: <333546.c2282199351@nixpkgs.nixlore.dev>
In-Reply-To: <333546@nixpkgs.nixlore.dev>
References: <333546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333546#issuecomment-2282199351
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DontEatOreo You may also want to go through the Swift files in the project, and check which frameworks are required: https://github.com/search?q=repo%3Aexelban%2Fstats%20%20path%3A*.swift%20%22import%22&type=code (`import` statements at the top)

I can see plenty, and I have a feeling they need to be added via `darwin.apple_sdk.frameworks`
