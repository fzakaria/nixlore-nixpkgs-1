From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: switch to cargoHash
Date: Sun, 14 Jul 2024 14:53:51 +0000
Message-ID: <327127.c2227376613@nixpkgs.nixlore.dev>
In-Reply-To: <327127@nixpkgs.nixlore.dev>
References: <327127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327127#issuecomment-2227376613
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we could quite tractably automate this treewide: hook into `postPatch`, output a hash of the `Cargo.lock` file, and compare against the `Cargo.lock` in‐tree?
