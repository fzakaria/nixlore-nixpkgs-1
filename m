From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitSetupHook: init
Date: Mon, 12 May 2025 17:13:30 +0000
Message-ID: <402320.c2873347563@nixpkgs.nixlore.dev>
In-Reply-To: <402320@nixpkgs.nixlore.dev>
References: <402320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402320#issuecomment-2873347563
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A better solution would be to utilize the fact that you can configure Git's config paths via environment variables, and set GIT_CONFIG_GLOBAL to $(mktemp).

Excellent idea, going to work on that.
