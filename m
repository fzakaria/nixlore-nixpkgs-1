From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fastqc: init at 0.12.1
Date: Mon, 11 Mar 2024 20:53:08 +0000
Message-ID: <294891.rc1520418485@nixpkgs.nixlore.dev>
In-Reply-To: <294891.patch.00af52229ec3@nixpkgs.nixlore.dev>
References: <294891@nixpkgs.nixlore.dev> <294891.patch.00af52229ec3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294891#discussion_r1520418485
X-GitHub-Login: leona-ya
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

[`with lib;` is now discouraged](https://github.com/NixOS/nixpkgs/pull/293767)
