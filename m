From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluelog: init at 1.1.2
Date: Tue, 07 Jan 2025 15:52:02 +0000
Message-ID: <371343.rc1905666240@nixpkgs.nixlore.dev>
In-Reply-To: <371343.rc1905624142@nixpkgs.nixlore.dev>
References: <371343@nixpkgs.nixlore.dev> <371343.rc1905624142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371343#discussion_r1905666240
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/bluelog/package.nix b/pkgs/by-name/bl/bluelog/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  checkPhase = ''
> +    $out/bin/bluelog -h > /dev/null
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp bluelog $out/bin/bluelog
> +  '';

Maybe? I don't know. I will try. Sorry, I have not contributed to nixpkgs in more than 4 years. I am a little rusty and not fully up to date.
