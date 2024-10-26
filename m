From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] fcitx5-mozc: 2.26.4220.102 -> 2.30.5544.102
Date: Sat, 26 Oct 2024 15:53:41 +0000
Message-ID: <346680.rc1817875031@nixpkgs.nixlore.dev>
In-Reply-To: <346680.rc1817771022@nixpkgs.nixlore.dev>
References: <346680@nixpkgs.nixlore.dev> <346680.rc1817771022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346680#discussion_r1817875031
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fc/fcitx5-mozc/package.nix b/pkgs/by-name/fc/fcitx5-mozc/package.nix
> @@ -0,0 +1,147 @@
> [...]
> +
> +      runHook postInstall
> +    '';
> +  };
> +
> +  passthru.tests = {
> +    inherit (nixosTests) fcitx5;
> +  };

Ok, squashed it.
