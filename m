From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Sat, 16 Dec 2023 00:33:48 +0000
Message-ID: <272380.rc1428610694@nixpkgs.nixlore.dev>
In-Reply-To: <272380.patch.83d8edbedeb4@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev> <272380.patch.83d8edbedeb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#discussion_r1428610694
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/signald/deps.json b/pkgs/applications/networking/instant-messengers/signald/deps.json
> @@ -0,0 +1,689 @@
> +{
> + "https://gitlab.com/api/v4/groups/6853927/-/packages/maven/org": {
> +  "signald#libsignal-client-aarch64-apple-darwin/0.21.1": {
> +   "jar": "GZyZBUokXraIAXXRoGMFoU48FzUym80J0XU2o/fbEgE=",
> +   "module": "Z6k9Pt5ac5il2uK2ngQn0Mc8utSRChIl+pO7UeOmbJs=",
> +   "pom": "b2SOa4rB+2SGAohZpsv7ZNUKPrcCBIONBiflsaLJA7A="

If those are supposed to be nix sri hashes, then they are missing the prefix.
