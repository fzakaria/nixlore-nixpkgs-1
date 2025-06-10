From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] replaceDependencies: Fix with ca-derivations
Date: Tue, 10 Jun 2025 19:53:32 +0000
Message-ID: <415661.c2960425498@nixpkgs.nixlore.dev>
In-Reply-To: <415661@nixpkgs.nixlore.dev>
References: <415661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415661#issuecomment-2960425498
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@philiptaron Yes. I found the root cause by `git bisect run`ing that test.
