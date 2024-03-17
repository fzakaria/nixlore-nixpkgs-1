From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixVersions.nix_2_{3,20}: update patch versions
Date: Sun, 17 Mar 2024 18:22:02 +0000
Message-ID: <296709.rc1527579238@nixpkgs.nixlore.dev>
In-Reply-To: <296709.rc1527567897@nixpkgs.nixlore.dev>
References: <296709@nixpkgs.nixlore.dev> <296709.rc1527567897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296709#discussion_r1527579238
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/common.nix b/pkgs/tools/package-management/nix/common.nix
> @@ -20,6 +20,7 @@ let
>    # Major.minor versions unaffected by CVE-2024-27297
>    unaffectedByFodSandboxEscape = [
>      "2.3"
> +    "2.17"

I repeat what I'm saying: a test of the exact version is a sufficient condition, not a necessary condition.
