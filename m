From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ppfetch: init at 0.6.0
Date: Sun, 21 Jul 2024 07:13:38 +0000
Message-ID: <328764.rc1685666174@nixpkgs.nixlore.dev>
In-Reply-To: <328764.r2190255503@nixpkgs.nixlore.dev>
References: <328764@nixpkgs.nixlore.dev> <328764.r2190255503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328764#discussion_r1685666174
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ppfetch/default.nix b/pkgs/tools/misc/ppfetch/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = " A colorful and prideful system info tool written in POSIX sh ";
> +    homepage = "https://github.com/yael333/ppfetch";
> +    license = licenses.mit;
> +    platforms = platforms.all;
> +    maintainers = with maintainers; [ ];

Would you be open to be a maintainer for this?
If yes please create a single commit to add yourself to the maintainers.list (see for an example)
and ensure that that commit comes before the ppfetch init commit in the commit history.
