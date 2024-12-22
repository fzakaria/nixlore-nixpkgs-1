From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanidm: discern normal build from provisioning build and fix 1_3 patches
Date: Sun, 22 Dec 2024 14:15:37 +0000
Message-ID: <367230.c2558470918@nixpkgs.nixlore.dev>
In-Reply-To: <367230@nixpkgs.nixlore.dev>
References: <367230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367230#issuecomment-2558470918
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ahh because pname is used by it. Looks like we can set `cargoDepsName = "kanidm"` to avoid having two hashes. https://nixos.org/manual/nixpkgs/unstable/#compiling-rust-applications-with-cargo
