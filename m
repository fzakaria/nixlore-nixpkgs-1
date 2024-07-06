From: "sephii" <sephii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seventeenlands: init at 0.1.42
Date: Sat, 06 Jul 2024 14:27:16 +0000
Message-ID: <320700.rc1667374938@nixpkgs.nixlore.dev>
In-Reply-To: <320700.rc1667368600@nixpkgs.nixlore.dev>
References: <320700@nixpkgs.nixlore.dev> <320700.rc1667368600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320700#discussion_r1667374938
X-GitHub-Login: sephii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/seventeenlands/package.nix b/pkgs/by-name/se/seventeenlands/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  propagatedBuildInputs = with python3.pkgs; [
> +    python-dateutil
> +    requests
> +    tkinter
> +  ];
> +
> +  meta = with lib; {
> +    description = "Simple client for passing relevant events from MTG Arena logs to the 17Lands REST endpoint.";

Thanks for the suggestion. I’ve updated the description but I left the "client" part, which I think is important.
