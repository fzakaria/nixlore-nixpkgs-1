From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aphorme: init at 0.1.19
Date: Wed, 17 Apr 2024 01:48:01 +0000
Message-ID: <304603.r2004848192@nixpkgs.nixlore.dev>
In-Reply-To: <304603@nixpkgs.nixlore.dev>
References: <304603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304603#pullrequestreview-2004848192
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Lgtm (and builds on my machine). One thing though: To speed up future time-to-review, consider adding a [`testVersion` test](https://nixos.org/manual/nixpkgs/unstable/#tester-testVersion). `aphorme --version` appears to contain the version :)
