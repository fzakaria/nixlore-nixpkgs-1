From: "kintrix007" <kintrix007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mtkclient: init at 2.0.1
Date: Tue, 15 Apr 2025 18:12:04 +0000
Message-ID: <365723.rc2045202275@nixpkgs.nixlore.dev>
In-Reply-To: <365723.rc1976648208@nixpkgs.nixlore.dev>
References: <365723@nixpkgs.nixlore.dev> <365723.rc1976648208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365723#discussion_r2045202275
X-GitHub-Login: kintrix007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mt/mtkclient/package.nix b/pkgs/by-name/mt/mtkclient/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +      pyusb
> +      setuptools
> +      shiboken6
> +      unicorn
> +      wheel
> +    ]
> +  );
> +

Oh, that is how you make it automatically figure out the wrappers. Good to know, thanks!
