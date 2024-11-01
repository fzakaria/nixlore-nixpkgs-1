From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deepsource: init at 0.8.6
Date: Fri, 01 Nov 2024 10:03:06 +0000
Message-ID: <324286.rc1825656571@nixpkgs.nixlore.dev>
In-Reply-To: <324286.rc1825654060@nixpkgs.nixlore.dev>
References: <324286@nixpkgs.nixlore.dev> <324286.rc1825654060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324286#discussion_r1825656571
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deepsource/package.nix b/pkgs/by-name/de/deepsource/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  vendorHash = "sha256-SsMq4ngq3sSOL28ysHTxTF4CT9sIcCIW7yIhBxIPrNs=";
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X=main.version=${version}"
> +  ];
> +

Also would be good to add a https://nixos.org/manual/nixpkgs/unstable/#versioncheckhook if possible.
