From: "litchipi" <litchipi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpt4all-bindings: init at version 3.2.1
Date: Fri, 13 Sep 2024 08:46:38 +0000
Message-ID: <340717.rc1758455107@nixpkgs.nixlore.dev>
In-Reply-To: <340717.rc1758214731@nixpkgs.nixlore.dev>
References: <340717@nixpkgs.nixlore.dev> <340717.rc1758214731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340717#discussion_r1758455107
X-GitHub-Login: litchipi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gpt4all-bindings/default.nix b/pkgs/development/python-modules/gpt4all-bindings/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +
> +  patches = [ ./setup_fixup.patch ];
> +  disabled = pythonOlder "3.12";
> +
> +  propagatedBuildInputs = [
> +    requests
> +    tqdm
> +  ];

Sorry I'll try to stick to the definitions in `setup.py` for my next Python packaging, instead of cooking using trial and error
