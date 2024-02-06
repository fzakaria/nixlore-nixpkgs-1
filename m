From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sesh: init at 0.12.0
Date: Tue, 06 Feb 2024 01:07:37 +0000
Message-ID: <286594.rc1479107617@nixpkgs.nixlore.dev>
In-Reply-To: <286594.patch.921210c87793@nixpkgs.nixlore.dev>
References: <286594@nixpkgs.nixlore.dev> <286594.patch.921210c87793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286594#discussion_r1479107617
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/sesh/package.nix b/pkgs/by-name/se/sesh/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +    repo = "sesh";
> +    rev = "v${version}";
> +    sha256 = "sha256-m/EcWh4wfna9PB/NN+MCRUsz5Er0OZ70AAumlKdrm/s=";
> +  };
> +
> +  vendorHash = "sha256-zt1/gE4bVj+3yr9n0kT2FMYMEmiooy3k1lQ77rN6sTk=";
> +
> +  ldflags = ["-s" "-w"];

```suggestion
  ldflags = [ "-s" "-w" ];
```
