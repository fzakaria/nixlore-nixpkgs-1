From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] auto-patchelf: refactor structuredAttrs support
Date: Wed, 11 Sep 2024 20:30:52 +0000
Message-ID: <340858.c2344645621@nixpkgs.nixlore.dev>
In-Reply-To: <340858@nixpkgs.nixlore.dev>
References: <340858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340858#issuecomment-2344645621
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > The Zig build hook appears to have been broken by these changes.
> > 
> > 
> > Do you mean the autoPatchelfHook ones specifically, or a previous PR @jcollie?
> 
> I'm not exactly sure which PR broke what, but I see this now when trying to build a Zig package:
> 
> `/nix/store/3bwyb6sw8qzir9prnh3609anzw9nvp6g-zig-hook/nix-support/setup-hook: line 15: concatTo: command not found`

This is very likely unrelated to this PR here. The `zig` hooks were changed in #335666. This is already on master. From what I can tell, building packages with zig still works.

Where (on which branch?) and how (any specific package to build?) can we reproduce this?
