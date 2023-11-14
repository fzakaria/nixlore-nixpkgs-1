From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Added games/gnoll dice roller
Date: Tue, 14 Nov 2023 10:35:52 +0000
Message-ID: <266976.rc1392366954@nixpkgs.nixlore.dev>
In-Reply-To: <266976.r1729423992@nixpkgs.nixlore.dev>
References: <266976@nixpkgs.nixlore.dev> <266976.r1729423992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266976#discussion_r1392366954
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/gnoll/default.nix b/pkgs/games/gnoll/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    repo = "GNOLL";
> +    rev = "v${version}";
> +    sha256 = "1s495qmakw2n50x11klf6wb2869b5v94wsihq4r19mqdbg1pxm1y";
> +  };
> +
> +  buildInputs = [ python39 flex bison ];
> +
> +  installPhase = "mkdir -p $out/bin ; mv build/dice $out/bin";

(I think it's slightly more common to have the two shell commands on individual lines, but I have also seen your stylistic preference. This is just for your information)
