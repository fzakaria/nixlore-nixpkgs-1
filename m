From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixVersions.nix_2_{3,20}: update patch versions
Date: Sun, 17 Mar 2024 17:30:27 +0000
Message-ID: <296709.rc1527567897@nixpkgs.nixlore.dev>
In-Reply-To: <296709@nixpkgs.nixlore.dev>
References: <296709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296709#discussion_r1527567897
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/common.nix b/pkgs/tools/package-management/nix/common.nix
> @@ -20,6 +20,7 @@ let
>    # Major.minor versions unaffected by CVE-2024-27297
>    unaffectedByFodSandboxEscape = [
>      "2.3"
> +    "2.17"

Shouldn't this list point to exact version (with patch, not just major and minor) in case if user will accidentally overlay versions and install insecure version?
