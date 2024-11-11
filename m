From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpb: init at 1.11.1
Date: Mon, 11 Nov 2024 14:02:37 +0000
Message-ID: <354821.rc1836720265@nixpkgs.nixlore.dev>
In-Reply-To: <354821.patch.fcb0131cc86c@nixpkgs.nixlore.dev>
References: <354821@nixpkgs.nixlore.dev> <354821.patch.fcb0131cc86c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354821#discussion_r1836720265
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpb/package.nix b/pkgs/by-name/mp/mpb/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "MIT Photonic-Bands: computation of photonic band structures in periodic media";
> +    homepage = "https://mpb.readthedocs.io/en/latest/";
> +    license = licenses.gpl2Only;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [
> +      sheevy

This only has meaning if you add yourself to https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix
That's okay if you wish to maintain that package long term. In that case make a separate commit, where you add yourself to that file. If not, it's also fine if you keep just me here. I will have a look on that package.
