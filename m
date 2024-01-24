From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yanic: init at 1.5.0
Date: Wed, 24 Jan 2024 20:04:46 +0000
Message-ID: <283528.rc1465476812@nixpkgs.nixlore.dev>
In-Reply-To: <283528.rc1465435116@nixpkgs.nixlore.dev>
References: <283528@nixpkgs.nixlore.dev> <283528.rc1465435116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283528#discussion_r1465476812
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

Hmm, I'm aware of the rule but didn't really connect the dots since it was the full form haha.

Well, even though a technicality, it's correct. Let's leave this suggestion then.
