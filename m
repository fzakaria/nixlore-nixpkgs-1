From: "jecaro" <jecaro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] id3: init at 0.81
Date: Wed, 30 Oct 2024 19:53:10 +0000
Message-ID: <342634.rc1823302231@nixpkgs.nixlore.dev>
In-Reply-To: <342634.rc1822214001@nixpkgs.nixlore.dev>
References: <342634@nixpkgs.nixlore.dev> <342634.rc1822214001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342634#discussion_r1823302231
X-GitHub-Login: jecaro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/id/id3/package.nix b/pkgs/by-name/id/id3/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "squell";
> +    repo = "id3";
> +    rev = "${version}";
> +    sha256 = "+h1wwgTB7CpbjyUAK+9BNRhmy83D+1I+cZ70E1m3ENk=";
> +  };
> +

Ok. I didn't know getting that kind of information from ofborg was possible. Thx :slightly_smiling_face:
