From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-git: use NIX_SSL_CERT_FILE as a fallback
Date: Thu, 22 Aug 2024 21:12:08 +0000
Message-ID: <335294.c2305647010@nixpkgs.nixlore.dev>
In-Reply-To: <335294@nixpkgs.nixlore.dev>
References: <335294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335294#issuecomment-2305647010
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This should be merged into `staging`, not `master`.

Disagree. The reason to target staging is if there are too many rebuilds, and there are an acceptable number in this PR. Because there's a continuous set of merges from master to staging, changes made on master will get to staging.
