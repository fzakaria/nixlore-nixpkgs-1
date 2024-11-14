From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eapmd5pass: init at 1.5
Date: Thu, 14 Nov 2024 17:04:05 +0000
Message-ID: <298424.rc1842599046@nixpkgs.nixlore.dev>
In-Reply-To: <298424.patch.36cce933141b@nixpkgs.nixlore.dev>
References: <298424@nixpkgs.nixlore.dev> <298424.patch.36cce933141b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298424#discussion_r1842599046
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ea/eapmd5pass/package.nix b/pkgs/by-name/ea/eapmd5pass/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    repo = "eapmd5pass";
> +    rev = "v${version}";
> +    hash = "sha256-DYoily2dX/mbDFpQivGZZ/JMTIblooMzeoMw19w1Ky4=";
> +  };
> +
> +  nativeBuildInputs = [ openssl_1_1 libpcap ];
> +
> +  installPhase = ''

Add runHook preInstall postInstall
