From: "nicolas-goudry" <nicolas-goudry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] finamp: init at 0.9.8-beta
Date: Sun, 16 Jun 2024 15:07:01 +0000
Message-ID: <315139.rc1641899298@nixpkgs.nixlore.dev>
In-Reply-To: <315139.rc1641434838@nixpkgs.nixlore.dev>
References: <315139@nixpkgs.nixlore.dev> <315139.rc1641434838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315139#discussion_r1641899298
X-GitHub-Login: nicolas-goudry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/finamp/package.nix b/pkgs/by-name/fi/finamp/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +    desktopName = "Finamp";
> +    genericName = "Music Player";
> +    exec = "finamp";
> +    icon = "finamp";
> +    startupWMClass = "finamp";
> +    comment = "An open source Jellyfin music player";
> +    categories = [
> +      "Audio"

Oh yes, that may be because builds are sandboxed.
