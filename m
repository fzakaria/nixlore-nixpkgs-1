From: "malikwirin" <malikwirin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-car: init at 2.16.0
Date: Sun, 15 Feb 2026 15:13:48 +0000
Message-ID: <423507.rc2809537171@nixpkgs.nixlore.dev>
In-Reply-To: <423507.rc2809426752@nixpkgs.nixlore.dev>
References: <423507@nixpkgs.nixlore.dev> <423507.rc2809426752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423507#discussion_r2809537171
X-GitHub-Login: malikwirin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/go-car/package.nix b/pkgs/by-name/go/go-car/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  buildInputs = [
> +    libpcap
> +  ];
> +
> +  ldflags = [
> +    "-s"
> +    "-w"

Looks also like an issue in nix-init.
I will look if it is still the current behavior there so it can be fixed
