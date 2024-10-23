From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pnpm.fetchDeps: multiple workspaces; better pnpmInstallFlags
Date: Wed, 23 Oct 2024 23:10:40 +0000
Message-ID: <350751.c2433735987@nixpkgs.nixlore.dev>
In-Reply-To: <350751@nixpkgs.nixlore.dev>
References: <350751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350751#issuecomment-2433735987
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My wisdom is to do `assert lib.throwIf … true;`, which formats nicely and is a somewhat pleasing “statement”. Also good for asserts.
