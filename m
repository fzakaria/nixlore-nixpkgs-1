From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Thu, 04 Jul 2024 20:38:48 +0000
Message-ID: <272380.c2209543240@nixpkgs.nixlore.dev>
In-Reply-To: <272380@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#issuecomment-2209543240
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ghidra was the only regression, I just fixed it (it has to be `JAVA_TOOL_OPTIONS` rather than `gradleFlagsArray`), armitage build fails because of a dependency, corretto doesn't even have darwin in meta.platforms so I'm not sure why it's being built
