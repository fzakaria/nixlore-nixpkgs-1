From: "juampivallejo" <juampivallejo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zen-browser: init at 1.0.1-a.22
Date: Wed, 06 Nov 2024 12:29:15 +0000
Message-ID: <347222.c2459624201@nixpkgs.nixlore.dev>
In-Reply-To: <347222@nixpkgs.nixlore.dev>
References: <347222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347222#issuecomment-2459624201
X-GitHub-Login: juampivallejo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ## `nixpkgs-review` result
> 
> Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).
> 
> Command: `nixpkgs-review pr 347222`
> ### `x86_64-linux`
> ❌ 1 package failed to build:
> 
> 
> looks like it failed cloning zen-components
> 
> ```shell
> Cloning into '/nix/store/j854as0b7sclw1i9p3y8kxcac6x4apqv-source/src/browser/base/content/zen-components'...
> fatal: could not read Username for 'https://github.com': No such device or address
> fatal: clone of 'https://github.com/zen-browser/components' into submodule path '/nix/store/j854as0b7sclw1i9p3y8kxcac6x4apqv-source/src/browser/base/content/zen-components' failed
> Failed to clone 'src/browser/base/content/zen-components'. Retry scheduled
> Cloning into '/nix/store/j854as0b7sclw1i9p3y8kxcac6x4apqv-source/src/browser/base/content/zen-components'...
> fatal: could not read Username for 'https://github.com': No such device or address
> fatal: clone of 'https://github.com/zen-browser/components' into submodule path '/nix/store/j854as0b7sclw1i9p3y8kxcac6x4apqv-source/src/browser/base/content/zen-components' failed
> Failed to clone 'src/browser/base/content/zen-components' a second time, aborting
> Cloning into '/nix/store/j854as0b7sclw1i9p3y8kxcac6x4apqv-source/src/browser/base/content/zen-components'...
> fatal: could not read Username for 'https://github.com': No such device or address
> fatal: clone of 'https://github.com/zen-browser/components' into submodule path '/nix/store/j854as0b7sclw1i9p3y8kxcac6x4apqv-source/src/browser/base/content/zen-components' failed
> Failed to clone 'src/browser/base/content/zen-components'. Retry scheduled
> Cloning into '/nix/store/j854as0b7sclw1i9p3y8kxcac6x4apqv-source/src/browser/base/content/zen-components'...
> fatal: could not read Username for 'https://github.com': No such device or address
> fatal: clone of 'https://github.com/zen-browser/components' into submodule path '/nix/store/j854as0b7sclw1i9p3y8kxcac6x4apqv-source/src/browser/base/content/zen-components' failed
> Failed to clone 'src/browser/base/content/zen-components' a second time, aborting
> ```

Zen-components was recently moved to the main repository (desktop), and it is no longer an independent repo. This probably caused the build problem.
