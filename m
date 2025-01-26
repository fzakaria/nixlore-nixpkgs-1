From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clock-rs: init at 0.1.213
Date: Sun, 26 Jan 2025 14:33:07 +0000
Message-ID: <372643.rc1929789707@nixpkgs.nixlore.dev>
In-Reply-To: <372643.patch.200775eb1153@nixpkgs.nixlore.dev>
References: <372643@nixpkgs.nixlore.dev> <372643.patch.200775eb1153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372643#discussion_r1929789707
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clock-rs/package.nix b/pkgs/by-name/cl/clock-rs/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    repo = "clock-rs";
> +    rev = "v${version}";
> +    sha256 = "06spnadlgy7902bqhhi6019ay5y55qfrarsfidp938icali9q5pi";
> +  };
> +
> +  cargoHash = "sha256-ir/IwhREheMSdElLYqp3/zHE54BMAK5/7f5/wyTd1yc=";
> +
> +  meta = with lib; {

Could you remove `with lib;` and reference its contents directly?
