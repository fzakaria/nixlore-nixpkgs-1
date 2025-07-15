From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drf-pydantic: init at 2.7.1
Date: Tue, 15 Jul 2025 03:02:06 +0000
Message-ID: <411728.rc2206181907@nixpkgs.nixlore.dev>
In-Reply-To: <411728.patch.7d692b1c1df0@nixpkgs.nixlore.dev>
References: <411728@nixpkgs.nixlore.dev> <411728.patch.7d692b1c1df0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411728#discussion_r2206181907
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/drf-pydantic/default.nix b/pkgs/development/python-modules/drf-pydantic/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  ];
> +
> +  nativeChecksInputs = [
> +    pytestCheckHook
> +  ];
> +
> +  meta = with lib; {
> +    description = "Use pydantic with the Django REST framework";

Set up `meta.changelog`

> https://github.com/georgebv/drf-pydantic/releases/tag/${src.tag}
