From: "Peefy" <Peefy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kcl-cli: init at 0.8.5
Date: Mon, 08 Apr 2024 05:53:28 +0000
Message-ID: <302488.rc1555256473@nixpkgs.nixlore.dev>
In-Reply-To: <302488.rc1555229688@nixpkgs.nixlore.dev>
References: <302488@nixpkgs.nixlore.dev> <302488.rc1555229688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302488#discussion_r1555256473
X-GitHub-Login: Peefy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kc/kcl/package.nix b/pkgs/by-name/kc/kcl/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  subPackages = [ "cmd/kcl" ];
> +
> +  meta = with lib; {
> +    description = "The KCL Command Line Interface (CLI";
> +    homepage = "https://github.com/kcl-lang/cli";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ ];

> Consider [adding yourself as a maintainer](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md). Otherwise, lgtm.

Thank you! Here's the maintainer PR: https://github.com/NixOS/nixpkgs/pull/302497
