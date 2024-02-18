From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pasco: init at 20040505_1
Date: Sun, 18 Feb 2024 13:27:25 +0000
Message-ID: <289580.rc1493766921@nixpkgs.nixlore.dev>
In-Reply-To: <289580.rc1493748121@nixpkgs.nixlore.dev>
References: <289580@nixpkgs.nixlore.dev> <289580.rc1493748121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289580#discussion_r1493766921
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pasco/package.nix b/pkgs/by-name/pa/pasco/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Examine the contents of Internet Explorer's cache files for forensic purposes";
> +    mainProgram = "pasco";
> +    homepage = "https://sourceforge.net/projects/fast/files/Pasco/";
> +    maintainers = with maintainers; [ d3vil0p3r ];
> +    platforms = platforms.unix;
> +    license = with licenses; [ free ];

https://github.com/NixOS/nixpkgs/blob/master/.editorconfig says that the last line of the file must end with a new line -- maybe your editor isn't adding them? https://stackoverflow.com/questions/44704968/visual-studio-code-insert-newline-at-the-end-of-files
