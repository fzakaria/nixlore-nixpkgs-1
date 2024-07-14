From: "dunxen" <dunxen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lianad: init at 6.0
Date: Sun, 14 Jul 2024 18:13:36 +0000
Message-ID: <323696.rc1677181242@nixpkgs.nixlore.dev>
In-Reply-To: <323696.patch.194f865bd43c@nixpkgs.nixlore.dev>
References: <323696@nixpkgs.nixlore.dev> <323696.patch.194f865bd43c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323696#discussion_r1677181242
X-GitHub-Login: dunxen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lianad/package.nix b/pkgs/by-name/li/lianad/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    mainProgram = "lianad";
> +    description = "A Bitcoin wallet leveraging on-chain timelocks for safety and recovery";
> +    homepage = "https://wizardsardine.com/liana";
> +    license = licenses.bsd3;
> +    maintainers = with maintainers; [ dunxen plebhash ];

If you add yourself in as a maintainer, you also have to have an entry for yourself, `plebhash` in https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix
