From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitify: 6.3.0 -> 6.4.1
Date: Sun, 01 Jun 2025 12:30:28 +0000
Message-ID: <412727.c2927153204@nixpkgs.nixlore.dev>
In-Reply-To: <412727@nixpkgs.nixlore.dev>
References: <412727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412727#issuecomment-2927153204
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like the issue only happens on specific platforms with nixpkgs-review. Every other platform I have is building without issue.
I will merge this PR because it doesn't seem like it will cause any issues on Hydra.
Upstream is using pnpm version 10 so I will create another PR to address that. Hopefully this will resolve the issue.
