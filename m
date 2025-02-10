From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maildir-rank-addr: init at 1.4.1
Date: Mon, 10 Feb 2025 10:00:41 +0000
Message-ID: <364888.rc1948756021@nixpkgs.nixlore.dev>
In-Reply-To: <364888.rc1948724205@nixpkgs.nixlore.dev>
References: <364888@nixpkgs.nixlore.dev> <364888.rc1948724205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364888#discussion_r1948756021
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maildir-rank-addr/package.nix b/pkgs/by-name/ma/maildir-rank-addr/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  vendorHash = "sha256-Mqx938j8LwM+bDnrK3V46FFy86JbVoh9Zxr/CA/egk8=";
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Generate a ranked addressbook from a maildir folder";
> +    homepage = "https://github.com/ferdinandyb/maildir-rank-addr";

`1.3.0` didn't have the `CHANGELOG.md` file yet, so I updated to `1.4.1` to prevent dead links.
