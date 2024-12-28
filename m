From: "4r7if3x" <4r7if3x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godini: init at 1.0.0, treegen: init at 1.1.0
Date: Sat, 28 Dec 2024 03:49:12 +0000
Message-ID: <368704.rc1898785579@nixpkgs.nixlore.dev>
In-Reply-To: <368704.rc1898781621@nixpkgs.nixlore.dev>
References: <368704@nixpkgs.nixlore.dev> <368704.rc1898781621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368704#discussion_r1898785579
X-GitHub-Login: 4r7if3x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/godini/package.nix b/pkgs/by-name/go/godini/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  };
> +
> +  vendorHash = "sha256-hocnLCzWN8srQcO3BMNkd2lt0m54Qe7sqAhUxVZlz1k=";
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X github.com/bilbilak/${pname}/config.Version=${version}"

Some other packages had used in-string variables as such, so I thought it's alright to do! For the sake of consistency, I replaced this variable with plain text everywhere...
