From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] piv-agent: init at 0.21.0
Date: Tue, 09 Apr 2024 11:20:26 +0000
Message-ID: <302264.rc1557470849@nixpkgs.nixlore.dev>
In-Reply-To: <302264.rc1557309193@nixpkgs.nixlore.dev>
References: <302264@nixpkgs.nixlore.dev> <302264.rc1557309193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302264#discussion_r1557470849
X-GitHub-Login: marsam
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

Good catch, thank you!
