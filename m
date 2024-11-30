From: "sielicki" <sielicki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.efa: init at 2.13.0
Date: Sat, 30 Nov 2024 09:01:50 +0000
Message-ID: <360347.rc1864169682@nixpkgs.nixlore.dev>
In-Reply-To: <360347.patch.ddcb770f0635@nixpkgs.nixlore.dev>
References: <360347@nixpkgs.nixlore.dev> <360347.patch.ddcb770f0635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360347#discussion_r1864169682
X-GitHub-Login: sielicki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/efa/default.nix b/pkgs/os-specific/linux/efa/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +  };
> +
> +  meta = with lib; {
> +    description = "Amazon Elastic Fabric Adapter (EFA) driver for Linux";
> +    homepage = "https://github.com/amzn/amzn-drivers";
> +    license = licenses.gpl2Only;
> +    maintainers = with maintainers; [
> +      sielicki

@arianvp we're both on `linuxPackages.ena`, but I didn't want to add you here without an ack. Let me know if you're willing to maintain this, too.
