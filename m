From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] alphafill: init at 2.1.0; libzeep, date, mrc: init
Date: Wed, 21 Aug 2024 00:59:16 +0000
Message-ID: <328849.rc1724147609@nixpkgs.nixlore.dev>
In-Reply-To: <328849.patch.243856465c71@nixpkgs.nixlore.dev>
References: <328849@nixpkgs.nixlore.dev> <328849.patch.243856465c71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328849#discussion_r1724147609
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libzeep/package.nix b/pkgs/by-name/li/libzeep/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    substituteInPlace CMakeLists.txt \
> +      --replace-fail "3.0.1 QUIET" ""
> +  '';
> +
> +  nativeBuildInputs = [ cmake ];
> +  buildInputs = [ boost date mrc ];
> +
> +  meta = {

Missing `platforms`
