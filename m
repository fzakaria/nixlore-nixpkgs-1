From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iscc: init at 6.2.2
Date: Mon, 01 Apr 2024 18:15:11 +0000
Message-ID: <300740.rc1546667730@nixpkgs.nixlore.dev>
In-Reply-To: <300740.patch.69051936b2c1@nixpkgs.nixlore.dev>
References: <300740@nixpkgs.nixlore.dev> <300740.patch.69051936b2c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300740#discussion_r1546667730
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/is/iscc/package.nix b/pkgs/by-name/is/iscc/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +      --replace "\$out" "$out"
> +
> +    chmod +x $out/bin/${name}
> +  '';
> +
> +
> +  meta = with lib; {
> +    description = "A compiler for Inno Setup, a tool for creating Windows installers.";

meta.description is supposed to be without a dot at the end.
