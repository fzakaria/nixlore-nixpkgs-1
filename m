From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: switch to cargoHash
Date: Sun, 14 Jul 2024 16:59:59 +0000
Message-ID: <327127.c2227413901@nixpkgs.nixlore.dev>
In-Reply-To: <327127@nixpkgs.nixlore.dev>
References: <327127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327127#issuecomment-2227413901
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Welp, I might have given to much importance to some random messages on the Nixpkgs issue tracker, then. But if that's the case, I do think it's worth updating the documentation. I do see `cargoHash` being presented first, but nowhere do I see it being explicitly recommended over `lockFile` in nixpkgs. Even after re-reading it, I just see the documentation presenting two ways of doing things, each with their pros and cons.
