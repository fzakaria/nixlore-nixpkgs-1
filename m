From: "eeedean" <eeedean@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lmstudio: 0.3.3 -> 0.3.4
Date: Thu, 10 Oct 2024 14:53:48 +0000
Message-ID: <347599.rc1795618695@nixpkgs.nixlore.dev>
In-Reply-To: <347599.patch.196fbd43c2e2@nixpkgs.nixlore.dev>
References: <347599@nixpkgs.nixlore.dev> <347599.patch.196fbd43c2e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347599#discussion_r1795618695
X-GitHub-Login: eeedean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lm/lmstudio/darwin.nix b/pkgs/by-name/lm/lmstudio/darwin.nix
> @@ -10,7 +10,7 @@ stdenv.mkDerivation {
>  
>    src = fetchurl {
>      url = "https://releases.lmstudio.ai/darwin/arm64/${version}/LM-Studio-${version}-arm64.dmg";

- [ ] url needs change including build revision:

`https://releases.lmstudio.ai/darwin/arm64/${version}/3/LM-Studio-${version}-arm64.dmg`

maybe, we even want to put the build revision into its own variable, as it is present in both URLs now?
`https://releases.lmstudio.ai/darwin/arm64/${version}/${build-revision}/LM-Studio-${version}-arm64.dmg`
