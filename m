From: "JoanMassachs" <JoanMassachs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] m1ddc: init at 1.2.0
Date: Thu, 30 May 2024 06:27:55 +0000
Message-ID: <310288.rc1620026585@nixpkgs.nixlore.dev>
In-Reply-To: <310288.rc1603354083@nixpkgs.nixlore.dev>
References: <310288@nixpkgs.nixlore.dev> <310288.rc1603354083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310288#discussion_r1620026585
X-GitHub-Login: JoanMassachs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/m1/m1ddc/package.nix b/pkgs/by-name/m1/m1ddc/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  '';
> +
> +  buildInputs = with darwin.apple_sdk_11_0.frameworks; [
> +    CoreDisplay
> +    Foundation
> +  ];
> +
> +  installPhase = ''

Like this, right? Thanks for the corrections!
