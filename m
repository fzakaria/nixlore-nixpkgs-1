From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fittrackee: 0.9.10 -> 0.10.2
Date: Tue, 03 Jun 2025 20:32:10 +0000
Message-ID: <413109.rc2124872814@nixpkgs.nixlore.dev>
In-Reply-To: <413109.rc2121882689@nixpkgs.nixlore.dev>
References: <413109@nixpkgs.nixlore.dev> <413109.rc2121882689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413109#discussion_r2124872814
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dramatiq-abort/default.nix b/pkgs/development/python-modules/dramatiq-abort/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [ "dramatiq_abort" ];
> +
> +  meta = with lib; {
> +    description = "Dramatiq extension to abort message";
> +    homepage = "https://github.com/Flared/dramatiq-abort";
> +    license = licenses.lgpl3;

looking at other similarly configured repos it seems to be plus is the default so I've switched to this.
