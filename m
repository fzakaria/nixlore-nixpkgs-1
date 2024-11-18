From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] desk-exec: init at 1.0.2
Date: Mon, 18 Nov 2024 11:21:36 +0000
Message-ID: <356280.rc1846418001@nixpkgs.nixlore.dev>
In-Reply-To: <356280.patch.14201d3a9d46@nixpkgs.nixlore.dev>
References: <356280@nixpkgs.nixlore.dev> <356280.patch.14201d3a9d46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356280#discussion_r1846418001
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/desk-exec/package.nix b/pkgs/by-name/de/desk-exec/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Execute programs defined in XDG desktop entries directly from the command line";
> +    homepage = "https://github.com/AxerTheAxe/desk-exec";
> +    license = licenses.unlicense;
> +    maintainers = [ maintainers.axertheaxe ];
> +    platforms = platforms.linux;

Add changelog and mainProgram here if possible.
