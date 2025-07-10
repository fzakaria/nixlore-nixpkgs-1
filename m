From: "hoh" <hoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-weasyprint: init at 2.4.0
Date: Thu, 10 Jul 2025 13:27:52 +0000
Message-ID: <424011.rc2197738181@nixpkgs.nixlore.dev>
In-Reply-To: <424011.rc2197594819@nixpkgs.nixlore.dev>
References: <424011@nixpkgs.nixlore.dev> <424011.rc2197594819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424011#discussion_r2197738181
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-weasyprint/default.nix b/pkgs/development/python-modules/django-weasyprint/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    weasyprint
> +  ];
> +
> +  doCheck = true;
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    pytest

Thanks, I removed it.
