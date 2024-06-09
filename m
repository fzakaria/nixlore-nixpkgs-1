From: "d4rkstar" <d4rkstar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nuv: init at 3.0.1-beta.2405292059
Date: Sun, 09 Jun 2024 06:31:06 +0000
Message-ID: <316731.rc1632183674@nixpkgs.nixlore.dev>
In-Reply-To: <316731.rc1632126554@nixpkgs.nixlore.dev>
References: <316731@nixpkgs.nixlore.dev> <316731.rc1632126554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316731#discussion_r1632183674
X-GitHub-Login: d4rkstar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nu/nuv/package.nix b/pkgs/by-name/nu/nuv/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "nuvolaris";
> +    repo = "nuv";
> +    rev = version;
> +    sha256 = "sha256-MdnBvlA4S2Mi/bcbE+O02x+wvlIrsK1Zc0dySz4FB/w=";
> +  };
> +

these two lines are after src. I leaved them in alphabetical order. Let me know if it's ok
