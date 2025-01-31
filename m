From: "kr-nn" <kr-nn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailrise: init at 1.4.0
Date: Fri, 31 Jan 2025 22:41:43 +0000
Message-ID: <378359.rc1938059389@nixpkgs.nixlore.dev>
In-Reply-To: <378359.patch.e00db38290d3@nixpkgs.nixlore.dev>
References: <378359@nixpkgs.nixlore.dev> <378359.patch.e00db38290d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378359#discussion_r1938059389
X-GitHub-Login: kr-nn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mailrise/default.nix b/pkgs/development/python-modules/mailrise/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +     aiosmtpd
> +     pyaml
> +  ];
> +  src = fetchFromGithub {
> +    owner = "YoRyan";
> +    repo = "mailrise";
> +    tag = version;
> +    sha256 = "sha256-4y15hENo7tKLTamHKKJ94RES3XUldj1pe+VU6AnLKPE=";

why the need to change that to hash?
