From: "michaelBelsanti" <michaelBelsanti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-packages: 1.0.0-alpha.6 -> 1.0.0-alpha.7
Date: Thu, 24 Apr 2025 20:39:10 +0000
Message-ID: <401497.c2828804675@nixpkgs.nixlore.dev>
In-Reply-To: <401497@nixpkgs.nixlore.dev>
References: <401497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401497#issuecomment-2828804675
X-GitHub-Login: michaelBelsanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would be nice to have one commit per package, but failing that, should be squashed into a single commit, because the way it's structured at the moment, there's an intermediate state where things will be broken due to patches being removed before the update.

I think we should also be adding the nixos-cosmic contributors who added some of these fixes as commit authors, and separate commits will make that easier.
