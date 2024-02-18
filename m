From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] gitbutler: init at 0.10.11
Date: Sun, 18 Feb 2024 10:44:47 +0000
Message-ID: <289664.rc1493735539@nixpkgs.nixlore.dev>
In-Reply-To: <289664.patch.b1770031c64a@nixpkgs.nixlore.dev>
References: <289664@nixpkgs.nixlore.dev> <289664.patch.b1770031c64a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289664#discussion_r1493735539
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitbutler-ui/package.nix b/pkgs/by-name/gi/gitbutler-ui/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +    downloadPage = homepage;
> +    changelog = "https://github.com/gitbutlerapp/gitbutler/releases/tag/release/${version}";
> +    license = {
> +      fullName = "Functional Source License, Version 1.0, MIT Change License";
> +      url = "https://github.com/gitbutlerapp/gitbutler/blob/master/LICENSE.md";
> +      free = false;
> +      redistributable = true;
> +    };

do we want to have this in `lib/licenses.nix`?
