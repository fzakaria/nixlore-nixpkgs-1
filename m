From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git: fix darwin to linux cross-compilation
Date: Sat, 12 Oct 2024 15:36:35 +0000
Message-ID: <348010.c2408603929@nixpkgs.nixlore.dev>
In-Reply-To: <348010@nixpkgs.nixlore.dev>
References: <348010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348010#issuecomment-2408603929
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, okay. It might be better for us to patch those `uname_*` variables (or just set them in `makeFlags`? I forget if those take precedence over variables in the Makefile), and ideally upstream would fix this, but this minimal fix seems reasonable. This causes a lot of rebuilds, so please retarget to the `staging` branch. A comment explaining why it’s necessary would be great too.
