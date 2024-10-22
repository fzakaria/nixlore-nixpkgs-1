From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.primp: init at 0.6.4
Date: Tue, 22 Oct 2024 18:35:20 +0000
Message-ID: <349614.rc1811206101@nixpkgs.nixlore.dev>
In-Reply-To: <349614.patch.2389fd114005@nixpkgs.nixlore.dev>
References: <349614@nixpkgs.nixlore.dev> <349614.patch.2389fd114005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349614#discussion_r1811206101
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -474,6 +474,7 @@ mapAliases ({
>    pyres = throw "pyres has been removed, since it is abandoned and broken"; # added 2023-06-20
>    pygeoip = throw "pygeoip has been removed, since it wash archived in April 2018"; # added 2024-07-27
>    pygeos = throw "pygeos has been removed, since it was merged with shapely 2.0"; # added 2024-05-26
> +  pyreqwest-impersonate = throw "pyreqwest has been renamed to primp"; # added 2024-10-22

Looks good to me as it's not a drop-in replacement (`import primp` vs. `import pyreqwest_impersonate`).
