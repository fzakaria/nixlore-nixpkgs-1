From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval: use xargs' native early termination feature
Date: Mon, 12 May 2025 18:11:15 +0000
Message-ID: <406495.c2873516151@nixpkgs.nixlore.dev>
In-Reply-To: <406495@nixpkgs.nixlore.dev>
References: <406495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406495#issuecomment-2873516151
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't work for me (on Linux, x86_64). With this change, eval doesn't terminate immediately when an error occurs like it does before. All chunks run to completion.
