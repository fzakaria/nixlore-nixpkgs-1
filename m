From: "gauravghodinde" <gauravghodinde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rexi: init at 1.2.0
Date: Mon, 14 Apr 2025 01:54:10 +0000
Message-ID: <398469.rc2041296161@nixpkgs.nixlore.dev>
In-Reply-To: <398469.patch.7c11907fdfdd@nixpkgs.nixlore.dev>
References: <398469@nixpkgs.nixlore.dev> <398469.patch.7c11907fdfdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398469#discussion_r2041296161
X-GitHub-Login: gauravghodinde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/rexi/package.nix b/pkgs/by-name/re/rexi/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "User-friendly terminal UI to interactively work with regular expressions.";
> +    homepage = "https://github.com/royreznik/rexi";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ ];
> +    mainProgram = "rexi";

who should i add as a maintainer
