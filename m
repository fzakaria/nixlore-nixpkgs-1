From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bmfdec: init at unstable
Date: Mon, 07 Jul 2025 03:59:50 +0000
Message-ID: <423079.rc2188916865@nixpkgs.nixlore.dev>
In-Reply-To: <423079.patch.fc9b8fb8db92@nixpkgs.nixlore.dev>
References: <423079@nixpkgs.nixlore.dev> <423079.patch.fc9b8fb8db92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423079#discussion_r2188916865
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

The repo doesn't have a license :thinking: Where did you get GPL-2 from?

If you insist on using it, specify `gpl2Plus` (`-or-later`) or `gpl2Only` instead, plain `gpl2` and `gpl3` are deprecated
