From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] owntone: init at 28.11
Date: Sun, 09 Feb 2025 23:50:32 +0000
Message-ID: <380701.rc1948272161@nixpkgs.nixlore.dev>
In-Reply-To: <380701.patch.5501f91084e2@nixpkgs.nixlore.dev>
References: <380701@nixpkgs.nixlore.dev> <380701.patch.5501f91084e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380701#discussion_r1948272161
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ow/owntone/package.nix b/pkgs/by-name/ow/owntone/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +    hash = "sha256-lUelBZy7kAJ9tkvVbmxfXHiANJvhrnQydZkWiuoYTNU=";
> +  };
> +
> +  nativeBuildInputs = [
> +    autoPatchelfHook
> +    autoreconfHook
> +  ];
> +

could you add `passthru.updateScript = nix-update-script { };`? Makes maintaining easier.
