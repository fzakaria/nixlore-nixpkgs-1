From: "nobodyinperson" <nobodyinperson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't use Signal-Desktop because it's outdated.
Date: Wed, 09 Oct 2024 11:56:39 +0000
Message-ID: <347465.c2402116966@nixpkgs.nixlore.dev>
In-Reply-To: <347465@nixpkgs.nixlore.dev>
References: <347465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347465#issuecomment-2402116966
X-GitHub-Login: nobodyinperson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Am i missing something?

Yes you are 🙂

This is the nixpkgs repository, the collection of packages for the nix package manager and NixOS. The way it works is that people make [PRs](https://github.com/NixOS/nixpkgs/pulls) to add updates to existing packages or add new packages.

People may open issues (like this one) to point out that certain things need to be done. In this case, [a PR to update Signal Desktop](https://github.com/NixOS/nixpkgs/pull/347467) is already opened **but still needs to be merged**. This issue is thus not needed, as the work to fix it has already been done. (As you can see there are thousands of issues and PRs open, and it is important to remove "noise" to keep an overview.)

**BUT**: Even if it gets merged, it'll be in nixpkgs **master** - so not even in the `unstable` branch, let alone one of the releases such as `24.05`. That'll take some time in addition.

I suggest you read about to how use `overrideAttrs` to manually update the Signal Desktop version in your `configuration.nix` or you learn how to import [that PR to update Signal Desktop](https://github.com/NixOS/nixpkgs/pull/347467) to use its Signal Desktop version.
