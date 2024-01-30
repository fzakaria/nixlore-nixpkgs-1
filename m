From: "raspher" <raspher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lubelogger: init at 1.2.1
Date: Tue, 30 Jan 2024 00:06:00 +0000
Message-ID: <283610.rc1470393110@nixpkgs.nixlore.dev>
In-Reply-To: <283610.rc1469397773@nixpkgs.nixlore.dev>
References: <283610@nixpkgs.nixlore.dev> <283610.rc1469397773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283610#discussion_r1470393110
X-GitHub-Login: raspher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lubelog/package.nix b/pkgs/by-name/lu/lubelog/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  meta = with lib; {
> +    description = "Vehicle Service Records and Maintainence Tracker";
> +    longDescription = ''
> +      Self-Hosted, Open-Source, Unconventionally-Named Vehicle Maintenance Records and Fuel Mileage Tracker
> +    '';
> +    homepage = "https://lubelogger.com";
> +    changelog = "https://github.com/hargata/lubelog/releases/tag/v1.0.9";
> +    license = licenses.mit;

I think it should be defined here, but I'd like to know what more experienced people than me think about it
