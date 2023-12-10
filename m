From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] signalhound-spike: init at 3.9.0
Date: Sun, 10 Dec 2023 15:18:05 +0000
Message-ID: <273240.rc1421768977@nixpkgs.nixlore.dev>
In-Reply-To: <273240.patch.360544f587c7@nixpkgs.nixlore.dev>
References: <273240@nixpkgs.nixlore.dev> <273240.patch.360544f587c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273240#discussion_r1421768977
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/signalhound-spike/default.nix b/pkgs/applications/science/electronics/signalhound-spike/default.nix
> @@ -0,0 +1,149 @@
> [...]
> +    zlib
> +    icu60
> +    double-conversion1
> +    glib
> +  ]
> +  + ":${stdenv.cc.cc.lib}/lib64";
> +
> +  installPhase = ''

Make sure to run the preInstall and postInstall hooks with `runHook preInstall` and same for the post install
