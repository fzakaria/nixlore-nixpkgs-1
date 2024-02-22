From: "nicolas-goudry" <nicolas-goudry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osc-cli: init at 1.11.0
Date: Thu, 22 Feb 2024 21:32:14 +0000
Message-ID: <290058.rc1499960202@nixpkgs.nixlore.dev>
In-Reply-To: <290058.rc1499876665@nixpkgs.nixlore.dev>
References: <290058@nixpkgs.nixlore.dev> <290058.rc1499876665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290058#discussion_r1499960202
X-GitHub-Login: nicolas-goudry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/osc-cli/package.nix b/pkgs/by-name/os/osc-cli/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    requests
> +    types-requests
> +    typing-extensions
> +    xmltodict
> +  ];
> +
> +  nativeCheckInputs = [
> +    python3.pkgs.pytest

Turns out tests require a working access and secret keys to work so I disabled them completely.
