From: "h3ndrik" <h3ndrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zitadel: 2.40.3 -> 2.42.10, build fixes and cleanup
Date: Wed, 17 Jan 2024 23:22:19 +0000
Message-ID: <277643.c1897409374@nixpkgs.nixlore.dev>
In-Reply-To: <277643@nixpkgs.nixlore.dev>
References: <277643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277643#issuecomment-1897409374
X-GitHub-Login: h3ndrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does anyone actively use this and have a working config / some place to point to?
The package builds fine for me (as an overlay) but I can't get it to run. CockroachDB somehow wouldn't work and I've given up on that since it's not free software anyways. I set up postgres and it seems to connect fine but Zitadel is stuck at the migration in the initial setup.
