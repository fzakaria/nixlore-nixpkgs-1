From: "steeleduncan" <steeleduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nav: init at 1.2.1
Date: Fri, 15 Nov 2024 08:20:03 +0000
Message-ID: <356071.rc1843364689@nixpkgs.nixlore.dev>
In-Reply-To: <356071.patch.b9ad375933e3@nixpkgs.nixlore.dev>
References: <356071@nixpkgs.nixlore.dev> <356071.patch.b9ad375933e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356071#discussion_r1843364689
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/nav/package.nix b/pkgs/by-name/na/nav/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +    '';
> +    homepage = "https://github.com/Jojo4GH/nav";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [
> +      David-Kopczynski
> +      Jojo4GH
> +    ];
> +    platforms = [

`platforms = platforms.linux` would be simpler here
