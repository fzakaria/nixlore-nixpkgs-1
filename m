From: "Neurofibromin" <Neurofibromin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mfaomp: init at 0.4.2
Date: Mon, 09 Jun 2025 09:34:47 +0000
Message-ID: <414760.rc2135393664@nixpkgs.nixlore.dev>
In-Reply-To: <414760.rc2134107520@nixpkgs.nixlore.dev>
References: <414760@nixpkgs.nixlore.dev> <414760.rc2134107520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414760#discussion_r2135393664
X-GitHub-Login: Neurofibromin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mf/mfaomp/package.nix b/pkgs/by-name/mf/mfaomp/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  '';
> +
> +  #  already done by cmake:
> +  #  postInstall = ''
> +  #
> +  #     install -Dm644 LICENSE $out/share/doc/${pname}/LICENSE.txt #this doesn't work because pname is not a known ...
> +  #  '';
> +

Done
