From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] latexminted: init at 0.1.0b2
Date: Tue, 28 May 2024 21:01:01 +0000
Message-ID: <315336.rc1617887248@nixpkgs.nixlore.dev>
In-Reply-To: <315336.rc1617274537@nixpkgs.nixlore.dev>
References: <315336@nixpkgs.nixlore.dev> <315336.rc1617274537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315336#discussion_r1617887248
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/latexminted/package.nix b/pkgs/by-name/la/latexminted/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  meta = {
> +    homepage = "https://pypi.org/project/latexminted";
> +    description = "Python executable for LaTeX minted package";
> +    mainProgram = "latexminted";
> +    license = lib.licenses.lppl13c;
> +    platforms = lib.platforms.unix;
> +    maintainers = with lib.maintainers; [ romildo ];

Done.
