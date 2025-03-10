From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.tiptapy: init at 0.20.0
Date: Mon, 10 Mar 2025 16:19:20 +0000
Message-ID: <388727.rc1987625354@nixpkgs.nixlore.dev>
In-Reply-To: <388727.patch.48172066346d@nixpkgs.nixlore.dev>
References: <388727@nixpkgs.nixlore.dev> <388727.patch.48172066346d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388727#discussion_r1987625354
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tiptapy/default.nix b/pkgs/development/python-modules/tiptapy/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [ jinja2 ];
> +  checkInputs = [ pytest ];
> +
> +  pythonImportsCheck = [ "tiptapy" ];
> +
> +  meta = with lib; {

remove with lib; as it increases eval times
