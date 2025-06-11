From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove Perl-based switch-to-configuration
Date: Wed, 11 Jun 2025 13:05:00 +0000
Message-ID: <414882.c2962625744@nixpkgs.nixlore.dev>
In-Reply-To: <414882@nixpkgs.nixlore.dev>
References: <414882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414882#issuecomment-2962625744
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When did we move away from the Perl-based switch-to-configration? IMHO, the first step should be just changing the default implementation, but keep both implementations (so that if/when regressions are detected, it's easy to roll back). Then, perhaps after a release cycle, remove the old implementation.
