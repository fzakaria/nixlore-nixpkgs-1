From: "Daru-san" <Daru-san@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mixxc: init at 0.2.2
Date: Fri, 26 Apr 2024 14:07:14 +0000
Message-ID: <305497.rc1581090103@nixpkgs.nixlore.dev>
In-Reply-To: <305497.rc1580951966@nixpkgs.nixlore.dev>
References: <305497@nixpkgs.nixlore.dev> <305497.rc1580951966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305497#discussion_r1581090103
X-GitHub-Login: Daru-san
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mixxc/package.nix b/pkgs/by-name/mi/mixxc/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +  outputs = [
> +    "out"
> +    "man"
> +  ];
> +
> +  nativeBuildInputs = [
> +    pkg-config

I was wondering how to fix that, I didn't know there was a feasible solution to that, it fixed issues with icons not showing up
