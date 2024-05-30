From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] geo-activity-playground: init and init several deps for it
Date: Thu, 30 May 2024 20:09:53 +0000
Message-ID: <277386.rc1621373759@nixpkgs.nixlore.dev>
In-Reply-To: <277386.patch.f796c8202b6a@nixpkgs.nixlore.dev>
References: <277386@nixpkgs.nixlore.dev> <277386.patch.f796c8202b6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277386#discussion_r1621373759
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fitdecode/default.nix b/pkgs/development/python-modules/fitdecode/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  format = "setuptools";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-G4XRMDyHZQwRN3pzInV+qhyvIpd2u9W1RVkd1oFRI+Q=";
> +  };
> +
> +  doCheck = false;

There are some tests https://github.com/polyvertex/fitdecode/tree/master/tests
