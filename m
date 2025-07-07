From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bmfdec: init at unstable
Date: Mon, 07 Jul 2025 04:00:25 +0000
Message-ID: <423079.rc2188917377@nixpkgs.nixlore.dev>
In-Reply-To: <423079.rc2188916865@nixpkgs.nixlore.dev>
References: <423079@nixpkgs.nixlore.dev> <423079.rc2188916865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423079#discussion_r2188917377
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bm/bmfdec/package.nix b/pkgs/by-name/bm/bmfdec/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +      -type f -executable \
> +      -exec install -D {} $out/bin/{} \;
> +  '';
> +
> +  meta = {
> +    description = "Decompile binary MOF file (BMF) from WMI buffer";
> +    homepage = "https://github.com/pali/bmfdec";
> +    license = lib.licenses.gpl2;

CC @pali for clarification
