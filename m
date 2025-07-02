From: "repparw" <repparw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] opencode: 0.0.52 -> 0.1.194
Date: Wed, 02 Jul 2025 20:53:32 +0000
Message-ID: <419604.c3029288637@nixpkgs.nixlore.dev>
In-Reply-To: <419604@nixpkgs.nixlore.dev>
References: <419604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419604#issuecomment-3029288637
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

space on pasted hashes on failing PR's

> I still have no success with fetchYarnDeps. For one, there is a bug with the generated yarn.lock file where @catalog: and @workspace:* are unquoted (see this https://github.com/oven-sh/bun/issues/20774 I opened). So, I have to manually fix the yarn.lock file.

Not sure, but seeing as current solution is working, I wouldn't put much time into the yarn solution.
Probably time is better spent into buildBunModule or the other bun hooks either way, as preference according to docs is to use the same runtime
