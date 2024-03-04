From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go, buildGoModule, buildGoPackage: default to 1.22
Date: Mon, 04 Mar 2024 08:06:17 +0000
Message-ID: <290212.rc1510730429@nixpkgs.nixlore.dev>
In-Reply-To: <290212.rc1497137234@nixpkgs.nixlore.dev>
References: <290212@nixpkgs.nixlore.dev> <290212.rc1497137234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290212#discussion_r1510730429
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25753,9 +25753,9 @@ with pkgs;
>    ### DEVELOPMENT / GO
>  
>    # the unversioned attributes should always point to the same go version
> -  go = go_1_21;
> -  buildGoModule = buildGo121Module;
> -  buildGoPackage = buildGo121Package;
> +  go = go_1_22;

> so nixpkgs-review got stuck, which probably explains why it's safer to wait for 1.22.1 release

I highly doubt that this is related to the update. There are some really big builds affected by updating Go, multiple electron/chromium builds, and nixpkgs-review has some issues with such big changes in general. I'm struggling as well building this on the hardware available to me, but that's really not related to the content of this PR.
