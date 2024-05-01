From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gema: init at 2.0
Date: Wed, 01 May 2024 06:11:35 +0000
Message-ID: <308152.rc1585928139@nixpkgs.nixlore.dev>
In-Reply-To: <308152.rc1585922531@nixpkgs.nixlore.dev>
References: <308152@nixpkgs.nixlore.dev> <308152.rc1585922531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308152#discussion_r1585928139
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gema/package.nix b/pkgs/by-name/ge/gema/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "General purpose text processing utility based on the concept of pattern matching.";
> +    homepage = "https://gema.sourceforge.net/";
> +    license = lib.licenses.mit;
> +    longDescription = "Reads an input file and copies it to an output file transforming the data as specified by the patterns defined by the user.";

I'm merely passing on what I have learned from others who generously shared their knowledge and expertise.
It would make day and be helpful for project if you feel like doing the same for others 🙂
