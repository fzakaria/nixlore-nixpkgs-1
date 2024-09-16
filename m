From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pid-fan-controller: init at 0.1.1, nixos/pid-fan-controller: init
Date: Mon, 16 Sep 2024 15:44:55 +0000
Message-ID: <336849.rc1761407615@nixpkgs.nixlore.dev>
In-Reply-To: <336849.patch.16ca4e3f447f@nixpkgs.nixlore.dev>
References: <336849@nixpkgs.nixlore.dev> <336849.patch.16ca4e3f447f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336849#discussion_r1761407615
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pid-fan-controller/package.nix b/pkgs/by-name/pi/pid-fan-controller/package.nix
> @@ -0,0 +1,24 @@
> [...]
> +  pname = "pid-fan-controller";
> +  version = "0.1.1";
> +  src = fetchFromGitHub {
> +    owner = "zimward";
> +    repo = pname;
> +    rev = version;
> +    hash = "sha256-ALR9Qa0AhcGyc3+7x5CEG/72+bJzhaEoIvQNL+QjldY=";
> +  };

```suggestion
  version = "0.1.1";

  src = fetchFromGitHub {
    owner = "zimward";
    repo = "pid-fan-controller";
    rev = version;
    hash = "sha256-ALR9Qa0AhcGyc3+7x5CEG/72+bJzhaEoIvQNL+QjldY=";
  };

```
see #277994
