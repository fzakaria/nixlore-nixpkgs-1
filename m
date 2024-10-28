From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ctune: init at 1.3.2
Date: Mon, 28 Oct 2024 23:42:33 +0000
Message-ID: <346944.rc1819899103@nixpkgs.nixlore.dev>
In-Reply-To: <346944.patch.dbd67057425c@nixpkgs.nixlore.dev>
References: <346944@nixpkgs.nixlore.dev> <346944.patch.dbd67057425c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346944#discussion_r1819899103
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ct/ctune/package.nix b/pkgs/by-name/ct/ctune/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  meta = {
> +    description = "A nice terminal nCurses (tui) internet radio player for Linux, browse and search from api.radio-browser.info";
> +    homepage = " https://github.com/An7ar35/ctune";
> +    changelog = "https://github.com/An7ar35/ctune/blob/master/CHANGELOG.md";
> +    license = lib.licenses.agpl3Plus;
> +    maintainers = with lib.maintainers; [ theobori ];
> +    mainProgram = "ctune";
> +    platforms = lib.platforms.linux;

Is this truly an upstream constraint of this package? It sounds to me like it could work on pretty much anything that looks like unix such as Darwin or \*BSD.
