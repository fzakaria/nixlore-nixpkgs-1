From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] piv-agent: init at 0.21.0
Date: Tue, 09 Apr 2024 09:27:39 +0000
Message-ID: <302264.rc1557309193@nixpkgs.nixlore.dev>
In-Reply-To: <302264.patch.110961b41048@nixpkgs.nixlore.dev>
References: <302264@nixpkgs.nixlore.dev> <302264.patch.110961b41048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302264#discussion_r1557309193
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/piv-agent/package.nix b/pkgs/by-name/pi/piv-agent/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  buildInputs =
> +    if stdenv.isDarwin
> +    then [ darwin.apple_sdk.frameworks.PCSC ]
> +    else [ pcsclite ];
> +
> +  meta = with lib; {
> +    description = "An SSH and GPG agent which you can use with your PIV hardware security device (e.g. a Yubikey";

```suggestion
    description = "An SSH and GPG agent which you can use with your PIV hardware security device (e.g. a Yubikey)";
```

Please enclose the brackets AHHHHHHHH
