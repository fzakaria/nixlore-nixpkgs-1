From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch-scatter: init at 2.1.2
Date: Thu, 06 Mar 2025 04:17:48 +0000
Message-ID: <387413.rc1982663949@nixpkgs.nixlore.dev>
In-Reply-To: <387413.rc1982437287@nixpkgs.nixlore.dev>
References: <387413@nixpkgs.nixlore.dev> <387413.rc1982437287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387413#discussion_r1982663949
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch-scatter/default.nix b/pkgs/development/python-modules/torch-scatter/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  build-system = [ setuptools ];
> +
> +  dependencies = [ torch ];
> +
> +  pythonImportsCheck = [ "torch_scatter" ];
> +
> +  meta = with lib; {

why is this? is there a benchmark comparison?
