From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-v5: init at 0.8.2
Date: Tue, 05 Nov 2024 15:15:20 +0000
Message-ID: <353564.rc1829536739@nixpkgs.nixlore.dev>
In-Reply-To: <353564.patch.1fd2711b2dcb@nixpkgs.nixlore.dev>
References: <353564@nixpkgs.nixlore.dev> <353564.patch.1fd2711b2dcb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353564#discussion_r1829536739
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-v5/package.nix b/pkgs/by-name/ca/cargo-v5/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [
> +    dbus
> +    udev
> +    openssl
> +  ];
> +

Would be good to add https://nixos.org/manual/nixpkgs/unstable/#versioncheckhook if possible
