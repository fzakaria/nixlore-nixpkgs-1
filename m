From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tint: init at 0.1.6
Date: Mon, 09 Jun 2025 16:56:28 +0000
Message-ID: <415360.rc2136081045@nixpkgs.nixlore.dev>
In-Reply-To: <415360.patch.52a4cdaeaeac@nixpkgs.nixlore.dev>
References: <415360@nixpkgs.nixlore.dev> <415360.patch.52a4cdaeaeac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415360#discussion_r2136081045
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tint/package.nix b/pkgs/by-name/ti/tint/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Command-line tool to recolor images using theme palettes";
> +    homepage = "https://github.com/ashish0kumar/tint";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ ashish0kumar ];
> +    mainProgram = "tint";
> +    platforms = platforms.unix;

```suggestion
  meta = {
    description = "Command-line tool to recolor images using theme palettes";
    homepage = "https://github.com/ashish0kumar/tint";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ ashish0kumar ];
    mainProgram = "tint";
    platforms = lib.platforms.unix;
```
