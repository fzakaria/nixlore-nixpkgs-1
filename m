From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixVersions.nix_2_26: fix cross
Date: Wed, 26 Mar 2025 17:57:29 +0000
Message-ID: <392832.c2755330151@nixpkgs.nixlore.dev>
In-Reply-To: <392832@nixpkgs.nixlore.dev>
References: <392832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392832#issuecomment-2755330151
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(And even if the override is sketchy, we probably should not change the public flag API of a package as central as Nix without a deprecation cycle or at least an explicit error message.)
