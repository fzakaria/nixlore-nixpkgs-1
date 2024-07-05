From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ollama: smaller cuda plus minor simplifications
Date: Fri, 05 Jul 2024 09:11:53 +0000
Message-ID: <324659.rc1666557268@nixpkgs.nixlore.dev>
In-Reply-To: <324659.rc1666047602@nixpkgs.nixlore.dev>
References: <324659@nixpkgs.nixlore.dev> <324659.rc1666047602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324659#discussion_r1666557268
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix

I used `apple_sdk_11_0` because of some [problem with a missing framework](https://github.com/NixOS/nixpkgs/pull/289108#issuecomment-1947684370) in it, and [this comment](https://github.com/NixOS/nixpkgs/pull/289165#issuecomment-1947732394) recommended using `apple_sdk_11_0` instead of `apple_sdk`, which seemed to work.

However, I think this was only a problem on platforms other than darwin, so switching to `apple_sdk` would probably still work right, though may cause warnings or errors with ofBorg's package evaluation.
