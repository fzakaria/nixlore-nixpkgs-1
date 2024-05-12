From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gguf: init at 0.6.0
Date: Sun, 12 May 2024 22:00:49 +0000
Message-ID: <311060.rc1597722914@nixpkgs.nixlore.dev>
In-Reply-To: <311060.rc1597712838@nixpkgs.nixlore.dev>
References: <311060@nixpkgs.nixlore.dev> <311060.rc1597712838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311060#discussion_r1597722914
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gguf/default.nix b/pkgs/development/python-modules/gguf/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  propagatedBuildInputs = [
> +    numpy
> +    poetry-core
> +  ];
> +
> +  doCheck = false;
> +
> +  meta = with lib; {

Sounds reasonable not to specify a `mainProgram` then
