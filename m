From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/taler: init module
Date: Tue, 06 Aug 2024 16:42:16 +0000
Message-ID: <332699.rc1705837857@nixpkgs.nixlore.dev>
In-Reply-To: <332699@nixpkgs.nixlore.dev>
References: <332699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332699#discussion_r1705837857
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libeufin/package.nix b/pkgs/by-name/li/libeufin/package.nix
> @@ -0,0 +1,100 @@
> [...]
> +  # TODO there's a postgres runner thingy you could use here
> +  doCheck = false;
> +
> +  meta = {
> +    homepage = "https://git.taler.net/libeufin.git/";
> +    description = "Integration and sandbox testing for FinTech APIs and data formats.";
> +    license = lib.licenses.agpl3Plus;
> +    maintainers = with lib.maintainers; [ atemu ];

Did @Atemu agree to this?
