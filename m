From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] the-way: pull source from github to be able to run unit tests
Date: Sun, 11 May 2025 12:30:34 +0000
Message-ID: <405637.r2831383995@nixpkgs.nixlore.dev>
In-Reply-To: <405637@nixpkgs.nixlore.dev>
References: <405637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405637#pullrequestreview-2831383995
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please switch the src to fetchFromGitHub, so we actually run the tests.

They specifically exclude the tests from crates.io: https://github.com/out-of-cheese-error/the-way/blob/master/Cargo.toml#L13
