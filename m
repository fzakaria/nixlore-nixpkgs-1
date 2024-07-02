From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_22: 22.3.0 -> 22.4.0
Date: Tue, 02 Jul 2024 09:17:26 +0000
Message-ID: <323982.rc1662170983@nixpkgs.nixlore.dev>
In-Reply-To: <323982.patch.28a85a8f9ac2@nixpkgs.nixlore.dev>
References: <323982@nixpkgs.nixlore.dev> <323982.patch.28a85a8f9ac2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323982#discussion_r1662170983
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/v22.nix b/pkgs/development/web/nodejs/v22.nix
> @@ -8,16 +8,12 @@ let
> [...]
>      ./disable-darwin-v8-system-instrumentation-node19.patch
>      ./bypass-darwin-xcrun-node16.patch
>      ./node-npm-build-npm-package-logic.patch
>      ./use-correct-env-in-tests.patch
> -    (fetchpatch2 {
> -      url = "https://github.com/nodejs/node/commit/534c122de166cb6464b489f3e6a9a544ceb1c913.patch";
> -      hash = "sha256-4q4LFsq4yU1xRwNsM1sJoNVphJCnxaVe2IyL6AeHJ/I=";
> -    })

https://github.com/nodejs/node/commit/534c122de166cb6464b489f3e6a9a544ceb1c913 has been backported upstream to 22.x release branch (https://github.com/nodejs/node/commit/33242ff042200f653568a496518f9b78124ec2da).
