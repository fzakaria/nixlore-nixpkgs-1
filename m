From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lubelogger: init at 1.2.1
Date: Sun, 11 Feb 2024 11:27:44 +0000
Message-ID: <283610.rc1485575225@nixpkgs.nixlore.dev>
In-Reply-To: <283610.rc1469397773@nixpkgs.nixlore.dev>
References: <283610@nixpkgs.nixlore.dev> <283610.rc1469397773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283610#discussion_r1485575225
X-GitHub-Login: Samasaur1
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

I asked in the Nix/NixOS Matrix room and they said `unfree`. I'm gonna use that and then put this license excerpt in `longDescription`
