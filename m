From: "networkException" <networkException@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uemacs: init at 4.0-unstable-2018-07-19
Date: Thu, 11 Jan 2024 00:25:17 +0000
Message-ID: <280151.rc1448136368@nixpkgs.nixlore.dev>
In-Reply-To: <280151.rc1448134551@nixpkgs.nixlore.dev>
References: <280151@nixpkgs.nixlore.dev> <280151.rc1448134551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280151#discussion_r1448136368
X-GitHub-Login: networkException
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ue/uemacs/package.nix b/pkgs/by-name/ue/uemacs/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    mkdir -p $out/{bin,share}
> +    make install
> +  '';
> +
> +  meta = with lib; {
> +    description = "Linus Torvalds's random version of microemacs with my private modificatons";
> +    homepage = "https://git.kernel.org/pub/scm/editors/uemacs/uemacs.git/about/";
> +    license = licenses.free;

I haven't found a better fitting license in our licenses :woman_shrugging:
