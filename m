From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rebels-in-the-sky: init at 1.0.29
Date: Sun, 02 Mar 2025 10:51:09 +0000
Message-ID: <385836.rc1976597152@nixpkgs.nixlore.dev>
In-Reply-To: <385836.rc1976480106@nixpkgs.nixlore.dev>
References: <385836@nixpkgs.nixlore.dev> <385836.rc1976480106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385836#discussion_r1976597152
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/rebels-in-the-sky/package.nix b/pkgs/by-name/re/rebels-in-the-sky/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +    })
> +  ];
> +
> +  # Otherwise tests will fail to create save directory
> +  # Permission denied: '/homeless-shelter'
> +  preCheck = ''
> +    export HOME=$(mktemp -d)
> +  '';

Done
