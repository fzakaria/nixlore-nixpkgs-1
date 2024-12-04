From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.efa: init at 2.13.0
Date: Wed, 04 Dec 2024 10:19:55 +0000
Message-ID: <360347.rc1869144796@nixpkgs.nixlore.dev>
In-Reply-To: <360347.rc1864169682@nixpkgs.nixlore.dev>
References: <360347@nixpkgs.nixlore.dev> <360347.rc1864169682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360347#discussion_r1869144796
X-GitHub-Login: arianvp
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

Feel free to add me
