From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] clash-{nyanpasu,verge-rev}: init
Date: Sat, 10 Feb 2024 13:22:15 +0000
Message-ID: <281360.rc1485107886@nixpkgs.nixlore.dev>
In-Reply-To: <281360.rc1485104764@nixpkgs.nixlore.dev>
References: <281360@nixpkgs.nixlore.dev> <281360.rc1485104764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281360#discussion_r1485107886
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clash-nyanpasu/package.nix b/pkgs/by-name/cl/clash-nyanpasu/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    mv usr/* $out
> +
> +    runHook postInstall
> +  '';
> +
> +  postFixup = "";
> +
> +  meta = old.meta // (with lib; {

Seems like it also applies to `clash-verge`?
I `diff`-ed the licenses and I think they are exactly the same.

![image](https://github.com/NixOS/nixpkgs/assets/68757440/c41bb0d3-68d9-4e6a-8357-cbcc7636de66)
