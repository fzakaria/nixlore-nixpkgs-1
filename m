From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-revise: macOS: Skip failing GPG test
Date: Fri, 28 Feb 2025 19:19:00 +0000
Message-ID: <385865.r2651600115@nixpkgs.nixlore.dev>
In-Reply-To: <385865@nixpkgs.nixlore.dev>
References: <385865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385865#pullrequestreview-2651600115
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does `__darwinAllowLocalNetworking = true;` fix this?

FWIW, I have moved over fully to Jujutsu these days, so I have limited interest in maintaining this package. If it’s important to you, you might want to consider adopting it.
