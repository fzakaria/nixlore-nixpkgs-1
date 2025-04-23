From: "tmplt" <tmplt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fmpy: init at 0.3.23
Date: Wed, 23 Apr 2025 09:39:46 +0000
Message-ID: <397658.rc2055667391@nixpkgs.nixlore.dev>
In-Reply-To: <397658.rc2037224393@nixpkgs.nixlore.dev>
References: <397658@nixpkgs.nixlore.dev> <397658.rc2037224393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397658#discussion_r2055667391
X-GitHub-Login: tmplt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fmpy/default.nix b/pkgs/development/python-modules/fmpy/default.nix
> @@ -0,0 +1,138 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "Simulate Functional Mockup Units (FMUs) in Python";
> +    homepage = "https://github.com/CATIA-Systems/FMPy";
> +    license = with licenses; [ bsd2 ];
> +    maintainers = with maintainers; [ balodja tmplt ];
> +    platforms = [ "x86_64-linux" "x86_64-darwin" ];

Good catch: no such explicit limitation.
