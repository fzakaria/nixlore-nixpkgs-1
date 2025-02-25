From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC >= 9.6 TemplateHaskell doesn't work in pkgsStatic
Date: Tue, 25 Feb 2025 02:30:47 +0000
Message-ID: <275304.c2680235809@nixpkgs.nixlore.dev>
In-Reply-To: <275304@nixpkgs.nixlore.dev>
References: <275304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275304#issuecomment-2680235809
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@angerman](https://github.com/angerman) So I _do_ need to build iserv?

If you don't have an internal-interperter capable GHC, yes. GHC will not build iserv on its own on-demand. Although hat's something my team is looking at (no timeline or guaranteed outcome yet though).
