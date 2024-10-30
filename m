From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-cloudwatch-agent: init at 1.300049.1
Date: Wed, 30 Oct 2024 18:14:00 +0000
Message-ID: <337212.c2447981991@nixpkgs.nixlore.dev>
In-Reply-To: <337212@nixpkgs.nixlore.dev>
References: <337212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337212#issuecomment-2447981991
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like we got an `aarch64-darwin` OfBorg worker this time.

@philipmw Do you want me to bump to [1.300048.1](https://github.com/aws/amazon-cloudwatch-agent/releases/tag/v1.300048.1) (released 3 hours ago) or should we just try and merge the current version and have `nix-update` submit a separate version bump PR? Not sure if there's anything critical you need from 1.300048.1.
