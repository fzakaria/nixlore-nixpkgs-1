From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] photini: init at 2024.2.1
Date: Tue, 02 Apr 2024 20:37:06 +0000
Message-ID: <300749.rc1548575103@nixpkgs.nixlore.dev>
In-Reply-To: <300749.patch.946357b866c0@nixpkgs.nixlore.dev>
References: <300749@nixpkgs.nixlore.dev> <300749.patch.946357b866c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300749#discussion_r1548575103
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/exiv2/default.nix b/pkgs/development/python-modules/exiv2/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "jim-easterbrook";
> +    repo = "python-exiv2";
> +    rev = "refs/tags/${version}";
> +    sha256 = "sha256-DX0pg80fOSkWqrIvcye0btZGglnizzM9ZEuVEpnEJKQ=";
> +  };
> +
> +  buildInputs = [

https://github.com/NixOS/nixpkgs/commit/b9138b7c072f55dcfd7b8c0747c3c4291bd0b28e
propagatedBuildInputs -> dependencies
