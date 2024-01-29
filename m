From: "raspher" <raspher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lubelogger: init at 1.2.1
Date: Mon, 29 Jan 2024 10:38:22 +0000
Message-ID: <283610.rc1469397773@nixpkgs.nixlore.dev>
In-Reply-To: <283610.r1848354424@nixpkgs.nixlore.dev>
References: <283610@nixpkgs.nixlore.dev> <283610.r1848354424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283610#discussion_r1469397773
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

> LubeLogger by Hargata Softworks is licensed under the MIT License for individual
and personal use. Commercial users and/or corporate entities are required 
to maintain an active subscription in order to continue using LubeLogger. 

I don't know how to include that commercial part, someone else may help
