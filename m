From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] woodpecker-*: 1.0.5 -> 2.2.2
Date: Fri, 26 Jan 2024 21:58:39 +0000
Message-ID: <284109.rc1468185634@nixpkgs.nixlore.dev>
In-Reply-To: <284109.patch.0effd3f42766@nixpkgs.nixlore.dev>
References: <284109@nixpkgs.nixlore.dev> <284109.patch.0effd3f42766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284109#discussion_r1468185634
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/continuous-integration/woodpecker/common.nix b/pkgs/development/tools/continuous-integration/woodpecker/common.nix
> @@ -26,7 +25,7 @@ in
>    ldflags = [
>      "-s"
>      "-w"
> -    "-X github.com/woodpecker-ci/woodpecker/version.Version=${version}"
> +    "-X go.woodpecker-ci.org/woodpecker/version.Version=${version}"

It looks like the version isn't picked up correctly, my server thinks I'm running the dev version.
