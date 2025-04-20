From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gefyra: init at 2.3.1
Date: Sun, 20 Apr 2025 02:02:10 +0000
Message-ID: <400103.rc2051615972@nixpkgs.nixlore.dev>
In-Reply-To: <400103.patch.b3383412b09e@nixpkgs.nixlore.dev>
References: <400103@nixpkgs.nixlore.dev> <400103.patch.b3383412b09e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400103#discussion_r2051615972
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gefyra/package.nix b/pkgs/by-name/ge/gefyra/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +        lib.makeBinPath [
> +          docker
> +          kubectl
> +        ]
> +      }
> +  '';
> +
> +  meta = with lib; {

remove with lib; as it increases eval times.
