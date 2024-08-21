From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pict-rs_0_3: drop
Date: Wed, 21 Aug 2024 19:34:18 +0000
Message-ID: <336077.c2302870545@nixpkgs.nixlore.dev>
In-Reply-To: <336077@nixpkgs.nixlore.dev>
References: <336077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336077#issuecomment-2302870545
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for trying it out! I’ll happily deal with that fix in this PR if you confirm it works. Do you think it would be a good idea for us to document an exact `services.pict-rs.package` setting that should work for the transition? Not knowing how to select a package from a pinned Nixpkgs was one of my big worries about these instructions. We should be able to use `builtins.fetchTarball` to avoid IFD.
