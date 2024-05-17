From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.tensorflow-bin: 2.15.0 -> 2.16.1
Date: Fri, 17 May 2024 09:38:52 +0000
Message-ID: <311945.c2117153316@nixpkgs.nixlore.dev>
In-Reply-To: <311945@nixpkgs.nixlore.dev>
References: <311945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311945#issuecomment-2117153316
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, this is good for me !

Summary:
- Everything builds fine on both `x86_64-linux` and `aarch64-linux` (successful `nixpkgs-review`)
- The `x86_64-darwin` version is not available because it depends on the broken `python311Packages.jaxlib` package.
- ~~It builds fine on `aarch64-darwin` but I cannot run `nixpkgs-review` because of https://github.com/NixOS/nixpkgs/pull/306372#issuecomment-2111688236. However, building `python311Packages.ctranslate2` works fine !~~
  Everything builds fine on `aarch64-darwin` (successful `nixpkgs-review`)

-> @samuela (or anyone) you may merge if no other objection is raised :)
