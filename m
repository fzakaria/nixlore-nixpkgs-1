From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] clash-{nyanpasu,verge-rev}: init
Date: Sat, 10 Feb 2024 13:11:58 +0000
Message-ID: <281360.rc1485104764@nixpkgs.nixlore.dev>
In-Reply-To: <281360.patch.78c63804e94f@nixpkgs.nixlore.dev>
References: <281360@nixpkgs.nixlore.dev> <281360.patch.78c63804e94f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281360#discussion_r1485104764
X-GitHub-Login: Aleksanaa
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

The license should be `gpl3Only` since the author has specified that the license is GPL3.0 at the bottom of the README. This also applies to clash-verge-rev. Correct me if I'm wrong.
