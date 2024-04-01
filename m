From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ophcrack-cli: init at 3.8.0
Date: Mon, 01 Apr 2024 01:07:57 +0000
Message-ID: <290113.rc1545879151@nixpkgs.nixlore.dev>
In-Reply-To: <290113@nixpkgs.nixlore.dev>
References: <290113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290113#discussion_r1545879151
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

i am pretty bash is case sensetive
