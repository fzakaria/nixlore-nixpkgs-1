From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-cloudwatch-agent: init at 1.300049.1
Date: Tue, 15 Oct 2024 00:20:13 +0000
Message-ID: <337212.c2412574704@nixpkgs.nixlore.dev>
In-Reply-To: <337212@nixpkgs.nixlore.dev>
References: <337212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337212#issuecomment-2412574704
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like we'll just never get an `aarch64-darwin` OfBorg worker. We can merge without it since there's no `passthru.tests` for that platform and I've already built the package on an M2 Mac.

@philipmw do you have write/merge permissions?
