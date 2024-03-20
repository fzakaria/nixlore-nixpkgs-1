From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages/aliases: init
Date: Wed, 20 Mar 2024 19:17:57 +0000
Message-ID: <297218.c2010424995@nixpkgs.nixlore.dev>
In-Reply-To: <297218@nixpkgs.nixlore.dev>
References: <297218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297218#issuecomment-2010424995
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm fully committed to seeing this through

So, just to confirm, we'll be removing `aliases.nix` once this migration is complete?

This still seems unnecessarily complex relative to just `autoAddOpenGLRunpathHook = lib.trivial.warn ...`. What's the benefit of doing it this way?
