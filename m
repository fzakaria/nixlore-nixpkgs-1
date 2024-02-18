From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pasco: init at 20040505_1
Date: Sun, 18 Feb 2024 11:55:44 +0000
Message-ID: <289580.rc1493749091@nixpkgs.nixlore.dev>
In-Reply-To: <289580.rc1493748121@nixpkgs.nixlore.dev>
References: <289580@nixpkgs.nixlore.dev> <289580.rc1493748121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289580#discussion_r1493749091
X-GitHub-Login: D3vil0p3r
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

Thank you. Is there a reason when I save the package.nix code by VSCodium and I save and push the change, the EditorConfig check produces an error related `Wrong new line` at the end despite I didn't put any new line at the end of the file? It forces me to update the file directly on GitHub.
