From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] animeko: init at 4.8.2
Date: Sat, 05 Apr 2025 21:30:02 +0000
Message-ID: <395941.rc2029974596@nixpkgs.nixlore.dev>
In-Reply-To: <395941.patch.bfc5245bf06f@nixpkgs.nixlore.dev>
References: <395941@nixpkgs.nixlore.dev> <395941.patch.bfc5245bf06f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395941#discussion_r2029974596
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/animeko/package.nix b/pkgs/by-name/an/animeko/package.nix
> @@ -0,0 +1,258 @@
> [...]
> +  doCheck = false;
> +
> +  desktopItems = [
> +    (makeDesktopItem {
> +      name = "animeko";
> +      exec = "Ani";
> +      icon = "animeko";
> +      comment = "集找番、追番、看番的一站式弹幕追番平台";

What about english comment? This one should be `Comment[zh_Hant]` I guess.
