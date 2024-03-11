From: "dflores1" <dflores1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fastqc: init at 0.12.1
Date: Mon, 11 Mar 2024 21:12:30 +0000
Message-ID: <294891.rc1520438199@nixpkgs.nixlore.dev>
In-Reply-To: <294891.rc1520418485@nixpkgs.nixlore.dev>
References: <294891@nixpkgs.nixlore.dev> <294891.rc1520418485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294891#discussion_r1520438199
X-GitHub-Login: dflores1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fastqc/package.nix b/pkgs/by-name/fa/fastqc/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +  '';
> +
> +  passthru.tests.version = testers.testVersion {
> +    package = finalAttrs.finalPackage;
> +    version = "v${finalAttrs.version}";
> +  };
> +
> +  meta = with lib; {

oh, ok. I will make the changes.
