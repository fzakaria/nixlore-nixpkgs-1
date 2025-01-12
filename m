From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fertilizer: init at 0.3.0
Date: Sun, 12 Jan 2025 17:50:11 +0000
Message-ID: <366988.rc1912501322@nixpkgs.nixlore.dev>
In-Reply-To: <366988.rc1911871449@nixpkgs.nixlore.dev>
References: <366988@nixpkgs.nixlore.dev> <366988.rc1911871449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366988#discussion_r1912501322
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/fertilizer/package.nix b/pkgs/by-name/fe/fertilizer/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    requests-mock
> +  ];
> +
> +  pythonImportsCheck = [ "fertilizer" ];
> +
> +  meta = {
> +    description = "Cross-seeding tool for music";
> +    homepage = "https://github.com/moleculekayak/fertilizer";

Yeah I will, I'm just away from a computer at the moment.
