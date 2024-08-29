From: "skeuchel" <skeuchel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] temurin-bin: support riscv64-linux
Date: Thu, 29 Aug 2024 18:52:29 +0000
Message-ID: <337620.c2318628465@nixpkgs.nixlore.dev>
In-Reply-To: <337620@nixpkgs.nixlore.dev>
References: <337620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337620#issuecomment-2318628465
X-GitHub-Login: skeuchel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suggest that instead of regenerating the `sources.json` entirely, you only add the new riscv64 bins. This is also how ppc64le was added in https://github.com/NixOS/nixpkgs/pull/209089. That way you avoid the mass rebuilds and it would be much easier to wave through since you would not touch any other platforms. Version bumps are a different story than the riscv64 enablement here, so it should be a separate PR.
