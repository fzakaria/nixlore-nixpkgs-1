From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] a-keys-path: init at 0.7.1
Date: Fri, 24 Jan 2025 13:21:53 +0000
Message-ID: <373994.rc1928671001@nixpkgs.nixlore.dev>
In-Reply-To: <373994.patch.ed500e2ebe6e@nixpkgs.nixlore.dev>
References: <373994@nixpkgs.nixlore.dev> <373994.patch.ed500e2ebe6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373994#discussion_r1928671001
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/a-/a-keys-path/package.nix b/pkgs/by-name/a-/a-keys-path/package.nix
> @@ -0,0 +1,116 @@
> [...]
> +    libXrender
> +    libglvnd
> +  ];
> +
> +  desktopItems = [
> +    (makeDesktopItem {
> +      name = "a-keys-path";
> +      exec = "a-keys-path";

Shouldn't this use the full path?
