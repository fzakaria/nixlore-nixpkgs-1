From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/codeowners-v2: only request if PR is still opened
Date: Sun, 11 May 2025 08:34:23 +0000
Message-ID: <403930.c2869630964@nixpkgs.nixlore.dev>
In-Reply-To: <403930@nixpkgs.nixlore.dev>
References: <403930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403930#issuecomment-2869630964
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is solved by #372475 on a more principal level. We don't trigger the codeowners job via `edited` anymore over there. Also this solves it for all the other workflows, not only codeowners, too.
