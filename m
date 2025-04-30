From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] olympus{,-unwrapped}: init at 25.04.20.01
Date: Wed, 30 Apr 2025 01:23:12 +0000
Message-ID: <309327.rc2067708342@nixpkgs.nixlore.dev>
In-Reply-To: <309327.rc2067703266@nixpkgs.nixlore.dev>
References: <309327@nixpkgs.nixlore.dev> <309327.rc2067703266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309327#discussion_r2067708342
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/olympus/unwrapped.nix b/pkgs/by-name/ol/olympus/unwrapped.nix
> @@ -0,0 +1,106 @@
> +{

Do you think it is better to have a `olympus-unwrapped` package or have it available in the passthru like `olympus.passthru.unwrapped`?
