From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcosmicAppHook: init
Date: Wed, 19 Feb 2025 22:56:44 +0000
Message-ID: <380312.c2669947935@nixpkgs.nixlore.dev>
In-Reply-To: <380312@nixpkgs.nixlore.dev>
References: <380312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380312#issuecomment-2669947935
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Nothing to test at the moment, it's a setup hook. I will follow up with more PRs in the `cosmic-*` packages to use the `libcosmicAppHook` once this PR is merged.
> > 
> > 
> > Any plans for the module portion of it as well?
> 
> Maybe we should wait for the beta to be released? Things are still very unstable for now... It might not be a good idea to ship it in nixpkgs. This is nothing more than my opinion.

I don't see why we should stop a module, the packages are already here, maybe we can add a disclaimer in the module description that says it's experimental?
