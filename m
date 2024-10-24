From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pnpm.fetchDeps: multiple workspaces; better pnpmInstallFlags
Date: Thu, 24 Oct 2024 05:08:41 +0000
Message-ID: <350751.c2434311755@nixpkgs.nixlore.dev>
In-Reply-To: <350751@nixpkgs.nixlore.dev>
References: <350751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350751#issuecomment-2434311755
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My wisdom is to do `assert lib.throwIf … true;`, which formats nicely and is a somewhat pleasing “statement”. Also good for asserts.

Fixed, a sanity check would be nice though just to double check the code actually makes sense. Evals properly on my machine, though.
