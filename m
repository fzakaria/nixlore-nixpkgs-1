From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.radicale-infcloud: fix radicale >=3.2 compatibility
Date: Mon, 03 Feb 2025 16:15:12 +0000
Message-ID: <379017.rc1939664130@nixpkgs.nixlore.dev>
In-Reply-To: <379017.patch.0740efbb32e4@nixpkgs.nixlore.dev>
References: <379017@nixpkgs.nixlore.dev> <379017.patch.0740efbb32e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379017#discussion_r1939664130
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/radicale-infcloud/default.nix b/pkgs/development/python-modules/radicale-infcloud/default.nix
> @@ -18,6 +19,14 @@ buildPythonPackage {
>      hash = "sha256-xzBWIx2OOkCtBjlff1Z0VqgMhxWtgiOKutXUadT3tIo=";
>    };
>  
> +  patches = [
> +    # Fix for: https://github.com/Unrud/RadicaleInfCloud/issues/26

Thanks, but could you rather link the corresponding PR? https://github.com/Unrud/RadicaleInfCloud/pull/27
