From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beets-unstable: 2024-12-02 -> 2025-03-12
Date: Wed, 19 Mar 2025 16:31:02 +0000
Message-ID: <390984.rc2003776602@nixpkgs.nixlore.dev>
In-Reply-To: <390984.patch.ee1e417d8846@nixpkgs.nixlore.dev>
References: <390984@nixpkgs.nixlore.dev> <390984.patch.ee1e417d8846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390984#discussion_r2003776602
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lap/default.nix b/pkgs/development/python-modules/lap/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  pythonImportsCheck = [ "lap" ];
> +  # See https://github.com/NixOS/nixpkgs/issues/255262
> +  preCheck = ''
> +    cd "$out"
> +  '';
> +
> +  meta = {
> +    description = "Linear Assignment Problem solver (LAPJV/LAPMOD). ";

Nitpick: description [should not end with punctuation](https://nixos.org/manual/nixpkgs/unstable/#var-meta-description)
