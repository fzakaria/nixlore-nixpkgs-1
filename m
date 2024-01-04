From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maltego: init at 4.6.0
Date: Thu, 04 Jan 2024 00:29:05 +0000
Message-ID: <276997.rc1441147060@nixpkgs.nixlore.dev>
In-Reply-To: <276997.rc1439057992@nixpkgs.nixlore.dev>
References: <276997@nixpkgs.nixlore.dev> <276997.rc1439057992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276997#discussion_r1441147060
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maltego/package.nix b/pkgs/by-name/ma/maltego/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +  '';
> +
> +    desktopItems = [
> +    (makeDesktopItem {
> +      name = finalAttrs.pname;
> +      desktopName = "Maltego";
> +      exec = finalAttrs.meta.mainProgram;
> +      icon = finalAttrs.pname;

If I would like to update this info in a state where the PR is already merged, do I need to create a new one? If so, what should be the name of the new PR?
