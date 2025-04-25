From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.grpc-stubs: init at 1.53.0.5
Date: Fri, 25 Apr 2025 22:28:49 +0000
Message-ID: <401836.rc2060963231@nixpkgs.nixlore.dev>
In-Reply-To: <401836.patch.c912397902c7@nixpkgs.nixlore.dev>
References: <401836@nixpkgs.nixlore.dev> <401836.patch.c912397902c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401836#discussion_r2060963231
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/grpc-stubs/default.nix b/pkgs/development/python-modules/grpc-stubs/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    rev = "${version}";
> +    hash = "sha256-an7xztaCqxOEmf74Rgb8q9u/WsojFYkBiwtLRa1qqBQ=";
> +  };
> +
> +  disabled = pythonOlder "3.6";
> +
> +  dependencies = [
> +    pytest

Is `pytest` an actual dependency? (it feels wrong to have it here)
