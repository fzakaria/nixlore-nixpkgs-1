From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages/aliases: init
Date: Sat, 30 Mar 2024 17:11:29 +0000
Message-ID: <297218.c2028307910@nixpkgs.nixlore.dev>
In-Reply-To: <297218@nixpkgs.nixlore.dev>
References: <297218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297218#issuecomment-2028307910
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So, just to confirm, we'll be removing aliases.nix once this migration is complete?

No, it needs to be there for the 24.05 release, so that people out-of-tree can get a decent migration path other than  '<deprecated package>' does not exist."

> This still seems unnecessarily complex relative to just autoAddOpenGLRunpathHook = lib.trivial.warn .... What's the benefit of doing it this way?

That's a hard fail for ofborg. In-tree we shouldn't be using deprecated items.
