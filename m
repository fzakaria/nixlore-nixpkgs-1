From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-cloudwatch-agent: init at 1.300044.0
Date: Sun, 15 Sep 2024 03:42:50 +0000
Message-ID: <341688.c2351341460@nixpkgs.nixlore.dev>
In-Reply-To: <341688@nixpkgs.nixlore.dev>
References: <341688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341688#issuecomment-2351341460
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have an existing PR that's just pending a maintainer + review.

https://github.com/NixOS/nixpkgs/pull/337212

It skips `start-amazon-cloudwatch-agent` instead of trying to play nice with its hardcoded paths (its functionality can be extracted into 1-2 extra systemd unit settings).
