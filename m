From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quickemu: 4.9.4 -> 4.9.4-unstable-2024-05-28
Date: Sat, 22 Jun 2024 04:37:44 +0000
Message-ID: <321653.r2133607995@nixpkgs.nixlore.dev>
In-Reply-To: <321653@nixpkgs.nixlore.dev>
References: <321653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321653#pullrequestreview-2133607995
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

one other thing, you'd need to hardcode `version = "4.9.5";` in the `testVersion` call for tests to pass
