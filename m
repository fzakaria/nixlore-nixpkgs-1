From: "beeb" <beeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lintspec: init at 0.2.0
Date: Thu, 20 Feb 2025 13:01:20 +0000
Message-ID: <383585.rc1963525566@nixpkgs.nixlore.dev>
In-Reply-To: <383585.rc1963473690@nixpkgs.nixlore.dev>
References: <383585@nixpkgs.nixlore.dev> <383585.rc1963473690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383585#discussion_r1963525566
X-GitHub-Login: beeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lintspec/package.nix b/pkgs/by-name/li/lintspec/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  useFetchCargoVendor = true;
> +  cargoHash = "sha256-sPf4Ipl3SkTJ933oBxBXFvwW12XxqOIcnpzLgrewajI=";
> +
> +  # tests run in CI on the source repo
> +  doTest = false;
> +
> +  meta = with lib; {

yes it's just a bit more code to write because it appears twice ^^
