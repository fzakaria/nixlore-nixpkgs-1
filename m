From: "haylinmoore" <haylinmoore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mymake: init at 2.3.6
Date: Mon, 07 Apr 2025 16:03:24 +0000
Message-ID: <396582.rc2031565846@nixpkgs.nixlore.dev>
In-Reply-To: <396582.rc2031531166@nixpkgs.nixlore.dev>
References: <396582@nixpkgs.nixlore.dev> <396582.rc2031531166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396582#discussion_r2031565846
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/my/mymake/package.nix b/pkgs/by-name/my/mymake/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Tool for compiling and running programs with minimal configuration.";
> +    homepage = "https://github.com/fstromback/mymake";
> +    maintainers = with maintainers; [ nobbele ];
> +    license = licenses.mit;
> +    platforms = platforms.linux;

 There's a lot of anti-patterns checked into nixpkgs just because of how old it is and how many different people do reviews. There's also just a lot of different opinions on how things should be done :D
