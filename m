From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] npmHooks.npmInstallHook: resolve symlinks when copying node_modules
Date: Sat, 10 Aug 2024 19:57:05 +0000
Message-ID: <333759.c2282261696@nixpkgs.nixlore.dev>
In-Reply-To: <333759@nixpkgs.nixlore.dev>
References: <333759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333759#issuecomment-2282261696
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Initially I thought this would classify as a mass rebuild but I just noticed it "only" affects 414 packages & previous changes to npm hooks also targeted `master`. So, I just switched the target branch.
