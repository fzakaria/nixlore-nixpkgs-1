From: "GiulioCocconi" <GiulioCocconi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.groq: init at 0.11.0
Date: Mon, 16 Sep 2024 09:14:42 +0000
Message-ID: <341587.rc1760796050@nixpkgs.nixlore.dev>
In-Reply-To: <341587.rc1760041616@nixpkgs.nixlore.dev>
References: <341587@nixpkgs.nixlore.dev> <341587.rc1760041616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341587#discussion_r1760796050
X-GitHub-Login: GiulioCocconi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/groq/default.nix b/pkgs/development/python-modules/groq/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    sniffio
> +    typing-extensions
> +  ];
> +
> +  pythonImportsCheck = [
> +    "groq"
> +  ];
> +

All the tests are heavily network-dependent, so I don't think they'd be usefull
