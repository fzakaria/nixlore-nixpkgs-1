From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seventeenlands: init at 0.1.42
Date: Sat, 06 Jul 2024 13:38:02 +0000
Message-ID: <320700.rc1667368600@nixpkgs.nixlore.dev>
In-Reply-To: <320700.patch.8cdb09fe99e0@nixpkgs.nixlore.dev>
References: <320700@nixpkgs.nixlore.dev> <320700.patch.8cdb09fe99e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320700#discussion_r1667368600
X-GitHub-Login: Aleksanaa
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

```suggestion
    description = "Passing relevant events from MTG Arena logs to the 17Lands REST endpoint, also named mtga-log-client";
```
