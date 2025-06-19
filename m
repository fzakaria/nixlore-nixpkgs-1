From: "mhemeryck" <mhemeryck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] structurizr-cli: init at 2025.05.28
Date: Thu, 19 Jun 2025 18:44:08 +0000
Message-ID: <417630.c2988886069@nixpkgs.nixlore.dev>
In-Reply-To: <417630@nixpkgs.nixlore.dev>
References: <417630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417630#issuecomment-2988886069
X-GitHub-Login: mhemeryck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Built on `x86_64-linux`. `coreutils`, `findutils` and `gnused` are there mostly to make `versionCheckHook` happy, because `gradle-application-plugin`'s launch script uses `xargs`, `tr`, `uname`, and `sed` to work. This really only isn't available when sandboxed but it's here for completeness. As of now it ships the entire kotlin compiler with it automatically, taking up 57/102 MB of the realisation... don't know it that's desirable or not...
> 
> `structurizr-cli/package.nix` but from source

Thanks for the effort!

I'm a bit mixed about it though, since it depends on all these workarounds just be able to build from source. On the other hand, that's a bit the magic that `nix` offers, it's nice to see all of the features that are available (and a little over my head as well, to be fully honest).

I think however though it would be better if these sort of fixes are handled at the original source repository.

Would you mind if we;d go ahead with the MR, built from the release instead and only reconsider this later on again?
