From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: playwright-driver.browsers
Date: Wed, 16 Jul 2025 08:44:18 +0000
Message-ID: <425505.c3077578672@nixpkgs.nixlore.dev>
In-Reply-To: <425505@nixpkgs.nixlore.dev>
References: <425505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425505#issuecomment-3077578672
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW I didn't find a hydra job for playwright-driver.browsers itself, but https://hydra.nixos.org/job/nixpkgs/trunk/aider-chat-with-playwright.x86_64-linux is a job that fails because of this.

Failure was introduced in the staging merge b47d4f01d4213715a1f09b999bab96bb6a5b675e, this will take a while to bisect...
