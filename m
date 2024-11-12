From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-ec2-utils: wrap programs
Date: Tue, 12 Nov 2024 17:16:48 +0000
Message-ID: <355259.rc1838491555@nixpkgs.nixlore.dev>
In-Reply-To: <355259.rc1837681538@nixpkgs.nixlore.dev>
References: <355259@nixpkgs.nixlore.dev> <355259.rc1837681538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355259#discussion_r1838491555
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amazon-ec2-utils/package.nix b/pkgs/by-name/am/amazon-ec2-utils/package.nix
> @@ -20,64 +26,84 @@ stdenv.mkDerivation rec {
> [...]
> +
> +  meta = {
>      description = "Contains a set of utilities and settings for Linux deployments in EC2";
>      homepage = "https://github.com/amazonlinux/amazon-ec2-utils";
> -    license = licenses.mit;
> -    maintainers = with maintainers; [
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [

Added.
