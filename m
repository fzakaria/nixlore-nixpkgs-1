From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mujoco: 2.3.7 -> 3.0.1, add Python bindings
Date: Sun, 12 Nov 2023 23:52:39 +0000
Message-ID: <266099.rc1390511223@nixpkgs.nixlore.dev>
In-Reply-To: <266099.rc1387392759@nixpkgs.nixlore.dev>
References: <266099@nixpkgs.nixlore.dev> <266099.rc1387392759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266099#discussion_r1390511223
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/robotics/mujoco/default.nix b/pkgs/applications/science/robotics/mujoco/default.nix
> @@ -1,122 +1,179 @@
> [...]
> -  };
> -  tinyxml2 = fetchFromGitHub {
> -    owner = "leethomason";
> -    repo = "tinyxml2";
> -    rev = "9a89766acc42ddfa9e7133c7d81a5bda108a0ade";
> -    hash = "sha256-YGAe4+Ttv/xeou+9FoJjmQCKgzupTYdDhd+gzvtz/88=";
> -  };
> +  pin = {

ok fair enough
