From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] ROS stuff: part 1
Date: Tue, 21 Jan 2025 21:57:31 +0000
Message-ID: <355629.rc1924414973@nixpkgs.nixlore.dev>
In-Reply-To: <355629.rc1923658806@nixpkgs.nixlore.dev>
References: <355629@nixpkgs.nixlore.dev> <355629.rc1923658806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355629#discussion_r1924414973
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/osrf-pycommon/default.nix b/pkgs/development/python-modules/osrf-pycommon/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  pname = "osrf-pycommon";
> +  version = "2.1.4";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "osrf";
> +    repo = "osrf_pycommon";
> +    rev = "refs/tags/${version}";

I think you fogot to rename the attribute on this one :)
