From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] BuildRustCrate: proc macros must be built for build's platform
Date: Thu, 20 Jun 2024 11:45:39 +0000
Message-ID: <317755.r2130203996@nixpkgs.nixlore.dev>
In-Reply-To: <317755@nixpkgs.nixlore.dev>
References: <317755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317755#pullrequestreview-2130203996
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested locally on a Mac machine trying to cross compile to wasm32 (which failed without this change). Also refactored the change a bit to be more minimal if you don't mind.

Reviewed-by: Kranzes <Kranzes@users.noreply.github.com>
