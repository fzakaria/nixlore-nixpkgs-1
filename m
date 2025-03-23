From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] endless-sky: 0.10.10 -> 0.10.12
Date: Sun, 23 Mar 2025 10:37:11 +0000
Message-ID: <388189.c2746138163@nixpkgs.nixlore.dev>
In-Reply-To: <388189@nixpkgs.nixlore.dev>
References: <388189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388189#issuecomment-2746138163
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm honestly not sure what the issue is here. Does Nix use a different SHA from all the other distributions?

Nix uses a content hash here, and the hash is formatted as SRI hash. So yes, the upstream SHA is not directly applicable.
