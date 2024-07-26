From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.powerdevil: not an optional feature
Date: Fri, 26 Jul 2024 10:31:28 +0000
Message-ID: <327070.c2252468207@nixpkgs.nixlore.dev>
In-Reply-To: <327070@nixpkgs.nixlore.dev>
References: <327070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327070#issuecomment-2252468207
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried cherry-picking this into my config and I think this caused SDDM to complain about missing ksvg which was previously propagated by this.
