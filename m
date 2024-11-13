From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] globalprotect-openconnect_2: init at 2.3.9
Date: Wed, 13 Nov 2024 15:15:18 +0000
Message-ID: <350777.rc1840554405@nixpkgs.nixlore.dev>
In-Reply-To: <350777.patch.cf460b6c4e9f@nixpkgs.nixlore.dev>
References: <350777@nixpkgs.nixlore.dev> <350777.patch.cf460b6c4e9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350777#discussion_r1840554405
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/globalprotect-openconnect_2/package.nix b/pkgs/by-name/gl/globalprotect-openconnect_2/package.nix
> @@ -0,0 +1,138 @@
> [...]
> +      ln -s ${gpgui}/share/polkit-1/ $out/share/
> +    '');
> +
> +  meta = {
> +    mainProgram = "gpclient";
> +    description = "A GlobalProtect VPN client for Linux, written in Rust, based on OpenConnect and Tauri, supports SSO with MFA, Yubikey, and client certificate authentication, etc.";
> +    longDescription = ''
> +      This package packages both the executables for the cli version of

```suggestion
      The package includes both the executables for the cli version of
```
