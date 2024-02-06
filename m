From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gerbolyze: init at v3.1.7, gerbonara: init at v1.2.0
Date: Tue, 06 Feb 2024 03:26:36 +0000
Message-ID: <286368.rc1479179427@nixpkgs.nixlore.dev>
In-Reply-To: <286368.rc1479015599@nixpkgs.nixlore.dev>
References: <286368@nixpkgs.nixlore.dev> <286368.rc1479015599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286368#discussion_r1479179427
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gerbolyze/package.nix b/pkgs/by-name/ge/gerbolyze/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +
> +    runHook postCheck
> +  '';
> +
> +  meta = with lib; {
> +    description = "Directly render SVG overlays into Gerber and Excellon files ";
> +    homepage = "https://github.com/jaseg/gerbolyze";
> +    license = with licenses; [ agpl3 ];

For both, just as long as the package has a main binary.
