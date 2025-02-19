From: "britter" <britter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nodejs_22
Date: Wed, 19 Feb 2025 11:04:48 +0000
Message-ID: <383044.c2668309476@nixpkgs.nixlore.dev>
In-Reply-To: <383044@nixpkgs.nixlore.dev>
References: <383044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383044#issuecomment-2668309476
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, so I built the package locally from HEAD of `release-24.11` and it succeeded. Maybe it's failing on Hydra because the test is flaky?
