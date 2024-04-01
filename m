From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rainbowcrack: init at 1.8
Date: Mon, 01 Apr 2024 06:27:04 +0000
Message-ID: <288895.rc1546008599@nixpkgs.nixlore.dev>
In-Reply-To: <288895.patch.b1f384c6f7b1@nixpkgs.nixlore.dev>
References: <288895@nixpkgs.nixlore.dev> <288895.patch.b1f384c6f7b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288895#discussion_r1546008599
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rainbowcrack/package.nix b/pkgs/by-name/ra/rainbowcrack/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    rev = "kali/${version}";
> +    hash = "sha256-y6jdFVQSO80YLLOitPAY8TVMUsi58B6+3bFoncwr+Qo=";
> +  };
> +
> +  buildInputs = [ alglib ];
> +
> +  installPhase = ''
> +    runHook preinstall

```suggestion
    runHook preInstall
```

those are case sensitive
