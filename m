From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dirsearch: init at 0.4.3
Date: Fri, 25 Oct 2024 12:00:56 +0000
Message-ID: <350550.rc1816552088@nixpkgs.nixlore.dev>
In-Reply-To: <350550.rc1816467810@nixpkgs.nixlore.dev>
References: <350550@nixpkgs.nixlore.dev> <350550.rc1816467810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350550#discussion_r1816552088
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dirsearch/default.nix b/pkgs/development/python-modules/dirsearch/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +    defusedxml
> +    idna
> +    jinja2
> +    markupsafe
> +    pyopenssl
> +    pyparsing
> +    pysocks
> +    pyspnego

It added as a replacement for `ntlm-auth`, because nixpkgs told me that `ntlm-auth` has been removed, and I should use `pyspnego`. `pyspnego` seems not to be a drop-in replacement tho, and the programs seems to work without it.
