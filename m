From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ant.hook: init, migrate a few packages
Date: Thu, 21 Nov 2024 21:51:42 +0000
Message-ID: <357162.c2492411623@nixpkgs.nixlore.dev>
In-Reply-To: <357162@nixpkgs.nixlore.dev>
References: <357162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357162#issuecomment-2492411623
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This blocks https://github.com/NixOS/nixpkgs/issues/357758. With regards to that issue, this PR will allow us to simply:
1. Rip out the code in `ant` that installs `ant-contrib`
2. Add an `ant-contrib` package to `nativeBuildInputs` where needed.

The above issue elaborates more on rationale and plans.
