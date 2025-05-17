From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/eval: fix process job with author id argument
Date: Sat, 17 May 2025 21:05:34 +0000
Message-ID: <408140.c2888583632@nixpkgs.nixlore.dev>
In-Reply-To: <408140@nixpkgs.nixlore.dev>
References: <408140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408140#issuecomment-2888583632
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since this part will not run in the `pull_request` event anyway, we don't need to wait for eval to finish.
