From: "wchresta" <wchresta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beeref: init at 0.3.3
Date: Mon, 24 Feb 2025 16:30:35 +0000
Message-ID: <324581.rc1968002692@nixpkgs.nixlore.dev>
In-Reply-To: <324581@nixpkgs.nixlore.dev>
References: <324581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324581#discussion_r1968002692
X-GitHub-Login: wchresta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rectangle-packer/default.nix b/pkgs/development/python-modules/rectangle-packer/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "rectangle-packer";
> +  version = "2.0.2";
> +
> +  src = fetchPypi {
> +    inherit pname version;

The newest commit (rev = 46fa636fc8637081845151b4a0b16e8f60a57638) does not depend on Cython<3 anymore. There has unfortunately not been a release for it, yet, but it should unblock this PR.
