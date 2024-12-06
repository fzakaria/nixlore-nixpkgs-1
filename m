From: "tomking" <tomking@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bolt-launcher: init at 0.9.0
Date: Fri, 06 Dec 2024 00:33:08 +0000
Message-ID: <338470.rc1872386643@nixpkgs.nixlore.dev>
In-Reply-To: <338470.rc1870286253@nixpkgs.nixlore.dev>
References: <338470@nixpkgs.nixlore.dev> <338470.rc1870286253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338470#discussion_r1872386643
X-GitHub-Login: tomking
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bolt-launcher/package.nix b/pkgs/by-name/bo/bolt-launcher/package.nix
> @@ -0,0 +1,177 @@
> [...]
> +      pango
> +      cairo
> +      gdk-pixbuf
> +      gtk2-x11
> +      libz
> +      libcap
> +      libsecret
> +      openssl_1_1

I imagine there are many people who want to install Bolt and are fine with it not being able to launch RS3. I think the feature flag approach makes sense, it would allow people to avoid needing insecure dependencies to use the launcher for other clients.

Obviously not up to me to make any decision on this -- but I took a stab at this here to use on my local if you are interested in pursuing this approach feel free to merge it in or to ignore if uninterested!

https://github.com/nezia1/nixpkgs/pull/1
