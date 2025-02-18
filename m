From: "brianmcgillion" <brianmcgillion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uv: 0.6.0 -> 0.6.1
Date: Tue, 18 Feb 2025 04:53:58 +0000
Message-ID: <383003.c2664606070@nixpkgs.nixlore.dev>
In-Reply-To: <383003@nixpkgs.nixlore.dev>
References: <383003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383003#issuecomment-2664606070
X-GitHub-Login: brianmcgillion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @drupol `uv: 0.5.31 -> 0.6.0` targeted to master

The general rule of thumb is that if a package causes over [500 rebuilds](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-causing-mass-rebuilds) it would be targeted for staging. The labels applied show that this PR falls into that category
