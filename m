From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: clean-up post `stdenvAdapters.useLibsFrom: init`
Date: Thu, 18 Jan 2024 14:38:42 +0000
Message-ID: <281750.rc1457536062@nixpkgs.nixlore.dev>
In-Reply-To: <281750.patch.e515cf0d08a7@nixpkgs.nixlore.dev>
References: <281750@nixpkgs.nixlore.dev> <281750.patch.e515cf0d08a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281750#discussion_r1457536062
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix

The question regarding https://github.com/NixOS/nixpkgs/blob/2589d8b825ce9d2e4456b038b18bc4ea780d1ad3/pkgs/stdenv/adapters.nix#L244-L246 is "do cc-wrappers compose"? In the current form, `useLibsFrom pkgs.stdenv pkgsStatic.gcc11Stdenv` is going to discard all of the flags related to static linkage I'm pretty sure
