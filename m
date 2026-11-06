From: "kleinbem" <kleinbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mesh-llm-ffi, mesh-llm-nodejs: init at 0.81.0; python3Packages.mesh-llm: init at 0.76.1
Date: Fri, 06 Nov 2026 23:19:54 +0000
Message-ID: <582939.c6698303170@nixpkgs.nixlore.dev>
In-Reply-To: <582939@nixpkgs.nixlore.dev>
References: <582939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582939#issuecomment-6698303170
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261106231954.6F_23tqXxATTqMQAZMrMW4Vp6qFJJuhwOLhBpAF7HEk@z>

Updated: `mesh-llm-nodejs` uses the platform's library suffix, so it builds on darwin, installs only what package.json publishes and drops the `lib/` symlink. `python3Packages.mesh-llm` follows the SDK's main as `0-unstable-2026-11-01`: the SDK has no releases. On darwin its tests now get the local network and ICU, as mesh-llm's do. Its changelog pointed at mesh-llm, so I removed it.

*Prepared with Claude Code (claude-opus-5-5).*
