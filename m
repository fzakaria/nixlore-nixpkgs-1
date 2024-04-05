From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nuget-to-nix: Add support for nuget.config
Date: Fri, 05 Apr 2024 16:35:39 +0000
Message-ID: <296134.c2040229990@nixpkgs.nixlore.dev>
In-Reply-To: <296134@nixpkgs.nixlore.dev>
References: <296134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296134#issuecomment-2040229990
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> you can do that by enabling restore with lock files on a project/solution level.

Are you sure it's actually deterministic?  In my experience, nuget will try to pull a package from all available sources, and just use 'one of them'.  It'll still be the same exact version of the package, but the contents vary between sources.
