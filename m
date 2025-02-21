From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.lida: init at 0.0.14
Date: Fri, 21 Feb 2025 00:41:10 +0000
Message-ID: <383724.rc1964565753@nixpkgs.nixlore.dev>
In-Reply-To: <383724.rc1964327563@nixpkgs.nixlore.dev>
References: <383724@nixpkgs.nixlore.dev> <383724.rc1964327563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383724#discussion_r1964565753
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lida/default.nix b/pkgs/development/python-modules/lida/default.nix
> @@ -0,0 +1,108 @@
> [...]
> +    web = [
> +      fastapi
> +      uvicorn
> +    ];
> +  };
> +
> +  # require network
> +  doCheck = false;

We can use `disabledTests` to disable specific test.

However , all tests in `lida` require network to run.
https://github.com/microsoft/lida/blob/main/tests
