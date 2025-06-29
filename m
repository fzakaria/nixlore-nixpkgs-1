From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/installer: ship the minimal ISO with networkmanager
Date: Sun, 29 Jun 2025 20:03:31 +0000
Message-ID: <421082.rc2173897153@nixpkgs.nixlore.dev>
In-Reply-To: <421082.patch.1ef7d6322889@nixpkgs.nixlore.dev>
References: <421082@nixpkgs.nixlore.dev> <421082.patch.1ef7d6322889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421082#discussion_r2173897153
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing.chapter.md b/nixos/doc/manual/installation/installing.chapter.md
> @@ -154,54 +154,13 @@ The boot process should have brought up networking (check `ip
> [...]
>  
> -On the graphical installer, you can configure the network, wifi
> -included, through NetworkManager. Using the `nmtui` program, you can do
> -so even in a non-graphical session. If you prefer to configure the
> -network manually, disable NetworkManager with
> +You can configure the network, wifi included, through NetworkManager.
> +Using the `nmtui` program, you can do so even in a non-graphical session.
> + If you prefer to configure the network manually, disable NetworkManager with

nit:
```suggestion
You can configure the network, WiFi included, through NetworkManager.
Using the `nmtui` program, you can do so even in a non-graphical session.
If you prefer to configure the network manually, disable NetworkManager with
```
