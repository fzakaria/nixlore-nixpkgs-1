From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.{gdsfactory,kfactory,klayout,rectangle-packer,rectpack,ruamel-yaml-string}: init
Date: Wed, 13 Nov 2024 08:57:23 +0000
Message-ID: <355506.rc1839777147@nixpkgs.nixlore.dev>
In-Reply-To: <355506.rc1839090011@nixpkgs.nixlore.dev>
References: <355506@nixpkgs.nixlore.dev> <355506.rc1839090011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355506#discussion_r1839777147
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gdsfactory/default.nix b/pkgs/development/python-modules/gdsfactory/default.nix
> @@ -0,0 +1,103 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "gdsfactory";
> +    repo = "gdsfactory";
> +    rev = "v${version}";
> +    hash = "sha256-wDz8QpRgu40FB8+otnGsHVn2e6/SWXIZgA1aeMqMhPQ=";
> +  };
> +
> +  nativeBuildInputs = [ flit-core ];

OK. I'll add all suggestions that I close and push them. Thanks for the review!
