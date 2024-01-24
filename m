From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yanic: init at 1.5.0
Date: Wed, 24 Jan 2024 19:22:47 +0000
Message-ID: <283528.rc1465435116@nixpkgs.nixlore.dev>
In-Reply-To: <283528.patch.a83e82c4e9b0@nixpkgs.nixlore.dev>
References: <283528@nixpkgs.nixlore.dev> <283528.patch.a83e82c4e9b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283528#discussion_r1465435116
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yanic/package.nix b/pkgs/by-name/ya/yanic/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "sha256-++tF6nTFIDeqWSqlBDXw/zEfl5YYa4ufzVZaUG2c8Zo=";
> +  };
> +
> +  vendorHash = "sha256-D9V53/+C/+iv1U4kVrYWzJ8iD0MA1QcR8f5ifejFhLo=";
> +
> +  meta = with lib; {
> +    description = "A Tool to collect and aggregate respondd data";

I think it's better to add the full form of the package as they advertise it in their GH description.
```suggestion
    description = "Yet another node info collector - A tool to collect and aggregate respondd data";
```
