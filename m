From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: semgrep-1.37.0
Date: Tue, 19 Dec 2023 23:04:56 +0000
Message-ID: <275525.c1863593307@nixpkgs.nixlore.dev>
In-Reply-To: <275525@nixpkgs.nixlore.dev>
References: <275525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275525#issuecomment-1863593307
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is that this package doesn't have support for aarch64-linux, as it shows in the package.meta.platforms. If you think that this package does support your architecture, you need to talk with the maintainers or open a PR to add support.
