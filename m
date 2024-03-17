From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixVersions.nix_2_{3,20}: update patch versions
Date: Sun, 17 Mar 2024 17:49:34 +0000
Message-ID: <296709.rc1527571555@nixpkgs.nixlore.dev>
In-Reply-To: <296709.rc1527567897@nixpkgs.nixlore.dev>
References: <296709@nixpkgs.nixlore.dev> <296709.rc1527567897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296709#discussion_r1527571555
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

No, because you cannot detect whether there's a CVE patch that fixes it or not.
