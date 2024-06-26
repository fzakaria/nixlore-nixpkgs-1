From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Wed, 26 Jun 2024 23:14:58 +0000
Message-ID: <272380.rc1655623452@nixpkgs.nixlore.dev>
In-Reply-To: <272380.rc1428610694@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev> <272380.rc1428610694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#discussion_r1655623452
X-GitHub-Login: chayleaf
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

I'm using sha256 rather than sri to keep the lockfiles slightly smaller, and because the URLs are all generated in the same way anyway.
