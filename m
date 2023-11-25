From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wofi-pass: init at 23.1.2
Date: Sat, 25 Nov 2023 17:37:13 +0000
Message-ID: <269769.rc1405182799@nixpkgs.nixlore.dev>
In-Reply-To: <269769.patch.76c0d6b39b40@nixpkgs.nixlore.dev>
References: <269769@nixpkgs.nixlore.dev> <269769.patch.76c0d6b39b40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269769#discussion_r1405182799
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pass/wofi-pass.nix b/pkgs/tools/security/pass/wofi-pass.nix
> @@ -0,0 +1,65 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "schmidtandreas";
> +    repo = "wofi-pass";
> +    rev = "v${version}";
> +    sha256 = "sha256-Z1a+nfnL6NXhufpCU7VIkwuifoS88Pf9qI8GCuP/Zqc=";
> +  };
> +
> +  buildInputs = [ makeWrapper ];

```suggestion
  nativeBuildInputs = [ makeWrapper ];
```
