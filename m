From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Mesa: reword expression
Date: Mon, 26 Feb 2024 06:07:30 +0000
Message-ID: <286071.rc1502080688@nixpkgs.nixlore.dev>
In-Reply-To: <286071.patch.ffe2d2fe9db0@nixpkgs.nixlore.dev>
References: <286071@nixpkgs.nixlore.dev> <286071.patch.ffe2d2fe9db0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286071#discussion_r1502080688
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -39,7 +71,6 @@
>      [
>        "amd" # AMD (aka RADV)
>        "microsoft-experimental" # WSL virtualized GPU (aka DZN/Dozen)
> -      "nouveau-experimental" # Nouveau (aka NVK)

And this
