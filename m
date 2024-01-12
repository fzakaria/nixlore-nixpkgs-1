From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nwg-hello: init at 0.1.6
Date: Fri, 12 Jan 2024 23:41:21 +0000
Message-ID: <280599.rc1451031258@nixpkgs.nixlore.dev>
In-Reply-To: <280599.rc1450981145@nixpkgs.nixlore.dev>
References: <280599@nixpkgs.nixlore.dev> <280599.rc1450981145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280599#discussion_r1451031258
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nw/nwg-hello/package.nix b/pkgs/by-name/nw/nwg-hello/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +  # '';
> +
> +  # Upstream has no tests
> +  doCheck = false;
> +
> +  meta = {
> +    homepage = "https://github.com/nwg-piotr/nwg-hello";
> +    description = "";

sorry, my force push didn't go before i left my computer.
