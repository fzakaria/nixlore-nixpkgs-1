From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dc3dd: init at 7.3.1
Date: Sun, 21 Jan 2024 23:41:22 +0000
Message-ID: <277966.rc1461214863@nixpkgs.nixlore.dev>
In-Reply-To: <277966.patch.98b95224c810@nixpkgs.nixlore.dev>
References: <277966@nixpkgs.nixlore.dev> <277966.patch.98b95224c810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277966#discussion_r1461214863
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dc/dc3dd/package.nix b/pkgs/by-name/dc/dc3dd/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "A patched version of dd that includes a number of features useful for computer forensics";
> +    mainProgram = "dc3dd";
> +    homepage = "https://sourceforge.net/projects/dc3dd/";
> +    maintainers = with maintainers; [ d3vil0p3r ];
> +    platforms = platforms.unix;
> +    license = licenses.gpl3Plus;

It would be nice if you could add a small comment, specifying to look inside the `COPYING` file of the source code. Sourceforge still says that it's `GPLv2`, which brought about some confusion.
