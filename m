From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] quantum-espresso: 6.6 -> 7.2
Date: Wed, 29 Nov 2023 09:04:50 +0000
Message-ID: <270650.rc1408966691@nixpkgs.nixlore.dev>
In-Reply-To: <270650.patch.46d88a276cab@nixpkgs.nixlore.dev>
References: <270650@nixpkgs.nixlore.dev> <270650.patch.46d88a276cab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270650#discussion_r1408966691
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libmbd/package.nix b/pkgs/by-name/li/libmbd/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  propagatedBuildInputs = [mpi];
> +
> +  meta = with lib; {
> +    description = " Many-body dispersion library";
> +    homepage = "https://github.com/libmbd/libmbd";
> +    license = licenses.mpl20;
> +    # platforms = platforms.linux;

```suggestion
    platforms = platforms.linux;
```
?
