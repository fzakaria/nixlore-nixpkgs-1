From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] try: 0.2.0 -> 0.2.0-unstable-2025-02-25
Date: Fri, 16 May 2025 09:32:10 +0000
Message-ID: <407566.rc2092702402@nixpkgs.nixlore.dev>
In-Reply-To: <407566.patch.d058b730b751@nixpkgs.nixlore.dev>
References: <407566@nixpkgs.nixlore.dev> <407566.patch.d058b730b751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407566#discussion_r2092702402
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/try/package.nix b/pkgs/by-name/tr/try/package.nix
> @@ -1,37 +1,68 @@
> [...]
>    meta = with lib; {
>      homepage = "https://github.com/binpash/try";
>      description = "Lets you run a command and inspect its effects before changing your live system";
>      mainProgram = "try";
> -    maintainers = with maintainers; [ pasqui23 ];
> +    maintainers = with maintainers; [
> +      pasqui23
> +      ezrizhu

Your going to need to add yourself to the maintainers list for this.

> When adding yourself as maintainer in the same pull request, make a separate commit with the message maintainers: add <handle>. Add the commit before those making changes to the package or module. See [Nixpkgs Maintainers](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) for details.
