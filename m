From: "aware70" <aware70@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] supercell-wx: init at 0.4.8
Date: Sun, 27 Oct 2024 21:12:09 +0000
Message-ID: <316266.rc1818183565@nixpkgs.nixlore.dev>
In-Reply-To: <316266.rc1818016367@nixpkgs.nixlore.dev>
References: <316266@nixpkgs.nixlore.dev> <316266.rc1818016367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316266#discussion_r1818183565
X-GitHub-Login: aware70
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/meteorology/supercell-wx/default.nix b/pkgs/applications/science/meteorology/supercell-wx/default.nix
> @@ -0,0 +1,158 @@
> [...]
> +  qtimageformats,
> +  tbb_2021_11,
> +  tzdata,
> +  substituteAll,
> +  python3,
> +  wrapQtAppsHook,
> +}:
> +let

I assume you mean `src`/`version` below these lines. I have made it so.
