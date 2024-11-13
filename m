From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] versitygw: init a 1.0.8
Date: Wed, 13 Nov 2024 02:30:27 +0000
Message-ID: <355413.rc1839288475@nixpkgs.nixlore.dev>
In-Reply-To: <355413.patch.6c69ff0fec26@nixpkgs.nixlore.dev>
References: <355413@nixpkgs.nixlore.dev> <355413.patch.6c69ff0fec26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355413#discussion_r1839288475
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/versitygw/package.nix b/pkgs/by-name/ve/versitygw/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  doCheck = false;
> +
> +  ldFlags = [
> +    "-s"
> +    "-w"
> +  ];
> +

Would be better to add https://nixos.org/manual/nixpkgs/unstable/#versioncheckhook if possible
