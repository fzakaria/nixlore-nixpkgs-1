From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hcdiag: init at 0.5.5
Date: Tue, 07 Jan 2025 15:55:00 +0000
Message-ID: <371689.rc1905670836@nixpkgs.nixlore.dev>
In-Reply-To: <371689.rc1905638171@nixpkgs.nixlore.dev>
References: <371689@nixpkgs.nixlore.dev> <371689.rc1905638171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371689#discussion_r1905670836
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hc/hcdiag/package.nix b/pkgs/by-name/hc/hcdiag/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +buildGoModule rec {
> +  pname = "hcdiag";
> +  version = "0.5.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "hashicorp";
> +    repo = pname;

Since it would be a problem when we (eventually) switch to the finalAttrs pattern: https://github.com/NixOS/nixpkgs/issues/310373. It's indeed a nonissue for now.
