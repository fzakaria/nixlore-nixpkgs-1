From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgit: Support fetching signed tags over dumb http transport
Date: Thu, 01 Feb 2024 00:25:10 +0000
Message-ID: <283663.c1920244352@nixpkgs.nixlore.dev>
In-Reply-To: <283663@nixpkgs.nixlore.dev>
References: <283663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283663#issuecomment-1920244352
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Testing advice welcome!

You could turn the test into a NixOS test, then you could spin up a local http server and test against that directly. That is a lot more involved though. I'll leave it to you.
