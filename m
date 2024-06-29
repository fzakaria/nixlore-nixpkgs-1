From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libliftoff: fix `override` mechanism by using `callPackage`
Date: Sat, 29 Jun 2024 17:11:28 +0000
Message-ID: <323404.c2198265233@nixpkgs.nixlore.dev>
In-Reply-To: <323404@nixpkgs.nixlore.dev>
References: <323404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323404#issuecomment-2198265233
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think both `callPackage` and `callPackages` are technically wrong here, but as long as there is no `pkgs.callExpression` (basically callPackage without the customization part) this should be a good enough solution
