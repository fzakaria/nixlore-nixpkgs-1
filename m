From: "henrirosten" <henrirosten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sbomnix: 1.4.5 -> 1.6.1
Date: Mon, 08 Apr 2024 09:27:04 +0000
Message-ID: <299429.rc1555511525@nixpkgs.nixlore.dev>
In-Reply-To: <299429.rc1553795253@nixpkgs.nixlore.dev>
References: <299429@nixpkgs.nixlore.dev> <299429.rc1553795253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299429#discussion_r1555511525
X-GitHub-Login: henrirosten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dfdiskcache/default.nix b/pkgs/development/python-modules/dfdiskcache/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  preCheck = ''
> +    # Needed for Permission denied: '/homeless-shelter'
> +    export HOME=$(mktemp -d)
> +  '';
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +

Fixed in https://github.com/NixOS/nixpkgs/pull/299429/commits/672238a89d2b499612ece9dcf53df01ab9d6ad19
