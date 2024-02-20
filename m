From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] gitbutler: init at 0.10.11
Date: Tue, 20 Feb 2024 08:14:21 +0000
Message-ID: <289664.rc1495397646@nixpkgs.nixlore.dev>
In-Reply-To: <289664.rc1493735539@nixpkgs.nixlore.dev>
References: <289664@nixpkgs.nixlore.dev> <289664.rc1493735539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289664#discussion_r1495397646
X-GitHub-Login: hacker1024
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

Turns out I'm slightly blind and 1.0 was in the Git history all along. I've moved the license into `licenses.nix` with a working link.
