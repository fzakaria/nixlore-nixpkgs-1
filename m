From: "gmacon" <gmacon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cwtch-ui: init at 1.15.0
Date: Wed, 19 Jun 2024 14:55:36 +0000
Message-ID: <320396.c2178913014@nixpkgs.nixlore.dev>
In-Reply-To: <320396@nixpkgs.nixlore.dev>
References: <320396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320396#issuecomment-2178913014
X-GitHub-Login: gmacon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failed on aarch64 with a linker error. Upstream doesn't support aarch64 builds for desktop linux (they support it for Android), but I understood this to be due to the way they handle building the C binding for the cwtch Go library, so I thought it would just work since Nix will build an appropriate shared object either way, but I guess not. For the moment, I'm just going to say this derivation doesn't support aarch64-linux.
