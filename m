From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gvisor: 20221102.1 -> 20231113.0
Date: Tue, 21 Nov 2023 03:14:56 +0000
Message-ID: <268853.rc1399979476@nixpkgs.nixlore.dev>
In-Reply-To: <268853.rc1399977294@nixpkgs.nixlore.dev>
References: <268853@nixpkgs.nixlore.dev> <268853.rc1399977294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268853#discussion_r1399979476
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/gvisor/default.nix b/pkgs/applications/virtualization/gvisor/default.nix
> @@ -18,11 +18,11 @@ buildGoModule rec {
>    src = fetchFromGitHub {
>      owner = "google";
>      repo = "gvisor";
> -    rev = "bf8eeee3a9eb966bc72c773da060a3c8bb73b8ff";
> -    sha256 = "sha256-rADQsJ+AnBVlfQURGJl1xR6Ad5NyRWSrBSpOFMRld+o=";
> +    rev = "cdaf5c462c4040ed4cc88989e43f7d373acb9d24";

gvisor tracks synthetic branch [`go`](https://github.com/google/gvisor/commits/go) because the release branches don't work with the normal go toolchain.

That commit is latest "Merge release-20231113.0-* (automated)" on the `go` branch: google/gvisor@cdaf5c462c4040ed4cc88989e43f7d373acb9d24.
