From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.python-idzip init at 0.3.9
Date: Thu, 15 Feb 2024 14:08:11 +0000
Message-ID: <289044.rc1491064724@nixpkgs.nixlore.dev>
In-Reply-To: <289044.patch.fa6812067d31@nixpkgs.nixlore.dev>
References: <289044@nixpkgs.nixlore.dev> <289044.patch.fa6812067d31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289044#discussion_r1491064724
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-idzip/default.nix b/pkgs/development/python-modules/python-idzip/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +  doCheck = true;
> +
> +  meta = with lib; {
> +    description = "Seekable, gzip compatible, compression format";
> +    homepage = "https://github.com/bauman/python-idzip";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ vizid ];
> +    platforms = platforms.linux;

Upstream does not mention a limitation. In the spec file for the RPMs they say `noarch`.
