From: "Dawoox" <Dawoox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neocities-cli: init at 0.0.18
Date: Fri, 23 Feb 2024 08:40:17 +0000
Message-ID: <290514.rc1500354316@nixpkgs.nixlore.dev>
In-Reply-To: <290514.rc1500334858@nixpkgs.nixlore.dev>
References: <290514@nixpkgs.nixlore.dev> <290514.rc1500334858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290514#discussion_r1500354316
X-GitHub-Login: Dawoox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neocities-cli/package.nix b/pkgs/by-name/ne/neocities-cli/package.nix
> @@ -0,0 +1,21 @@
> [...]
> +bundlerApp {
> +  pname = "neocities";
> +  gemdir = ./.;
> +  exes = [ "neocities" ];
> +
> +  passthru.updateScript = bundlerUpdateScript "neocities";
> +
> +  meta = with lib; {

No problem, to be honest if my code was better written you would take way less time to verify my PR each time
