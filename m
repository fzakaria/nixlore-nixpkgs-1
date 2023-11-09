From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mujoco: 2.3.7 -> 3.0.1, add Python bindings
Date: Thu, 09 Nov 2023 01:54:27 +0000
Message-ID: <266099.rc1387391473@nixpkgs.nixlore.dev>
In-Reply-To: <266099.patch.dd6fa9c2e691@nixpkgs.nixlore.dev>
References: <266099@nixpkgs.nixlore.dev> <266099.patch.dd6fa9c2e691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266099#discussion_r1387391473
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/robotics/mujoco/default.nix b/pkgs/applications/science/robotics/mujoco/default.nix
> @@ -1,122 +1,179 @@
> [...]
>    '';
>  
> +  passthru.pin = { inherit (pin) lodepng eigen3 abseil-cpp; };
> +
>    meta = with lib; {
> -    description = "Multi-Joint dynamics with Contact. A general purpose physics simulator.";
> +    description =
> +      "Multi-Joint dynamics with Contact. A general purpose physics simulator.";

nit: let's leave this so as to minimize impact to git blame
