From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [24.05] vaultwarden: 1.30.5 -> 1.31.0 -> 1.32.0
Date: Mon, 12 Aug 2024 10:33:35 +0000
Message-ID: <334099.c2283616327@nixpkgs.nixlore.dev>
In-Reply-To: <334099@nixpkgs.nixlore.dev>
References: <334099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334099#issuecomment-2283616327
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't realize we need a newer Rust. In that case we might just want to apply the security fixes as patches.

Also, please use `git cherry-pick -x`.
