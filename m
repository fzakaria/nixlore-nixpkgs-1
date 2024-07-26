From: "1adept" <1adept@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushell: 0.95.0 -> 0.96.0
Date: Fri, 26 Jul 2024 16:35:58 +0000
Message-ID: <329681.c2253110406@nixpkgs.nixlore.dev>
In-Reply-To: <329681@nixpkgs.nixlore.dev>
References: <329681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329681#issuecomment-2253110406
X-GitHub-Login: 1adept
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixpkgs-review rev update-nushell` successfully build all packages after adding `pkg-config` and `openssl` to the query plugin.

Not sure what to do about the nushell test failures. I didnt see any on my end when building ...?
