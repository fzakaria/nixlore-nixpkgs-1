From: "astro" <astro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openwebrxplus: init at 1.2.70
Date: Wed, 09 Oct 2024 22:56:15 +0000
Message-ID: <347566.rc1794330719@nixpkgs.nixlore.dev>
In-Reply-To: <347566.rc1794148679@nixpkgs.nixlore.dev>
References: <347566@nixpkgs.nixlore.dev> <347566.rc1794148679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347566#discussion_r1794330719
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openwebrxplus/package.nix b/pkgs/by-name/op/openwebrxplus/package.nix
> @@ -0,0 +1,204 @@
> [...]
> +    js8py
> +    owrx_connector
> +    soapysdr-with-plugins
> +  ];
> +
> +  buildInputs = [ direwolf sox wsjtx codecserver ];
> +
> +  pythonImportsCheck = [ "csdr" "owrx" "test" ];

Ok, `csdr` and `pycsdr` work both.
