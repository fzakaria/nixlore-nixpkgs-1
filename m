From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clang-tools: Improve wrapper script, add tests
Date: Sun, 28 Dec 2025 18:28:29 +0000
Message-ID: <354755.c3694943712@nixpkgs.nixlore.dev>
In-Reply-To: <354755@nixpkgs.nixlore.dev>
References: <354755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354755#issuecomment-3694943712
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In that case what should exactly remain in that commit? 🤔 (i.e. what would use those `finalAttrs`)

Haha you are right :) If you have nothing to use `finalAttrs` with then maybe drop this commit.
