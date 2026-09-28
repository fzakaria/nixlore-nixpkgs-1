From: "transcaffeine" <transcaffeine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nexus: 3.70.1-02 -> 3.96.3-01, adopt
Date: Mon, 28 Sep 2026 14:09:16 +0000
Message-ID: <418246.rc4123122860@nixpkgs.nixlore.dev>
In-Reply-To: <418246.rc4122907094@nixpkgs.nixlore.dev>
References: <418246@nixpkgs.nixlore.dev> <418246.rc4122907094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418246#discussion_r4123122860
X-GitHub-Login: transcaffeine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nexus_3/package.nix b/pkgs/by-name/ne/nexus_3/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +    inherit (nixosTests) nexus;
> +  };
> +
> +  meta = {
> +    description = "Repository manager for binary software components";
> +    homepage = "https://www.sonatype.com/products/sonatype-nexus-oss";
> +    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
> +    license = lib.licenses.epl10;

The distributed tarball (at http://download.sonatype.com/nexus/3/nexus-3.96.3-01-linux-x86_64.tar.gz) contains the (from what i can tell) unmodified EPL1.0 in OSS-LICENSE.txt) - @jopejoe1 if i may ask for license input?
