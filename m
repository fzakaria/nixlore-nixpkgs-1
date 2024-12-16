From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dns-over-https: init at 2.3.7
Date: Mon, 16 Dec 2024 22:01:56 +0000
Message-ID: <365313.rc1887638207@nixpkgs.nixlore.dev>
In-Reply-To: <365313.patch.64372b2717f6@nixpkgs.nixlore.dev>
References: <365313@nixpkgs.nixlore.dev> <365313.patch.64372b2717f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365313#discussion_r1887638207
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dn/dns-over-https/package.nix b/pkgs/by-name/dn/dns-over-https/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +buildGoModule rec {
> +  pname = "dns-over-https";
> +  version = "2.3.7";
> +
> +  src = fetchFromGitHub {
> +    owner = "m13253";
> +    repo = pname;
> +    tag = "v${version}";

Are you sure that the tag has a `v` prefix ?
