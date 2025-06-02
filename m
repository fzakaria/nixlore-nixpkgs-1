From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add `libconfuse` support to `pkgs.formats`
Date: Mon, 02 Jun 2025 13:34:51 +0000
Message-ID: <401565.c2930759964@nixpkgs.nixlore.dev>
In-Reply-To: <401565@nixpkgs.nixlore.dev>
References: <401565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401565#issuecomment-2930759964
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Do you have any examples where not escaping the `${` would be more surprising?
> 
> As a nixos user, if I see a string option, I expect to be a plain, uninteresting string, not some DSL. If the type is something like "libconfuse config", then I agree with you that we should not escape these `${...}` expressions!

There's many cases in nixpkgs where a module option supports some form of env var references. I think that is a useful feature. I've never seen a type for "string with env var references", usually the exact interpretation depends on the underlying software.
