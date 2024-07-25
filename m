From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rPackages.torch: use binary package for installation
Date: Thu, 25 Jul 2024 18:39:26 +0000
Message-ID: <328980.c2251168629@nixpkgs.nixlore.dev>
In-Reply-To: <328980@nixpkgs.nixlore.dev>
References: <328980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328980#issuecomment-2251168629
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I will close this PR so that we can keep the discussion in https://github.com/NixOS/nixpkgs/pull/273536 for now. Should we decide to use binaries, I can re-open it. But this PR here would only be useful for the CPU version, because in my testing I could not get the "torch-gpu" binary package to work.
