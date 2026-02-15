From: "malikwirin" <malikwirin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-car: init at 2.16.0
Date: Sun, 15 Feb 2026 15:24:26 +0000
Message-ID: <423507.rc2809557751@nixpkgs.nixlore.dev>
In-Reply-To: <423507.rc2809437559@nixpkgs.nixlore.dev>
References: <423507@nixpkgs.nixlore.dev> <423507.rc2809437559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423507#discussion_r2809557751
X-GitHub-Login: malikwirin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/go-car/package.nix b/pkgs/by-name/go/go-car/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    libpcap
> +  ];
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +  ];
> +

It did not work. I opened up an feature request upstream: https://github.com/ipld/go-car/issues/644
