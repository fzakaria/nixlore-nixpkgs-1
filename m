From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] sublist3r: init at 1.1
Date: Tue, 26 Nov 2024 17:56:44 +0000
Message-ID: <357035.rc1859015672@nixpkgs.nixlore.dev>
In-Reply-To: <357035.patch.0ea44db4e82c@nixpkgs.nixlore.dev>
References: <357035@nixpkgs.nixlore.dev> <357035.patch.0ea44db4e82c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357035#discussion_r1859015672
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sublist3r/default.nix b/pkgs/tools/security/sublist3r/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  };
> +
> +  dependencies = with python3Packages; [
> +    requests
> +    dnspython
> +  ];
> +
> +  doCheck = false;

Explain why (no tests in upstream/tests fail/etc)
