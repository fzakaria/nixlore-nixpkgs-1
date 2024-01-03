From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ory: init at 0.2.2
Date: Wed, 03 Jan 2024 17:16:03 +0000
Message-ID: <278477.rc1440696565@nixpkgs.nixlore.dev>
In-Reply-To: <278477.patch.0f5af6f6b7f6@nixpkgs.nixlore.dev>
References: <278477@nixpkgs.nixlore.dev> <278477.patch.0f5af6f6b7f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278477#discussion_r1440696565
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/ory/package.nix b/pkgs/by-name/or/ory/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  nativeBuildInputs = [
> +    installShellFiles
> +  ];
> +
> +  subPackages = [ "." ];
> +
> +  CGO_ENABLED = 1;
> +  GO111MODULE = "on";

It's set by default in buildGoModule, we can omit this.
