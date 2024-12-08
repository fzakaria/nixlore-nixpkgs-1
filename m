From: "macaquinyho" <macaquinyho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant-custom-components.huawei_solar: init at 1.4.1
Date: Sun, 08 Dec 2024 16:16:44 +0000
Message-ID: <360835.rc1874941657@nixpkgs.nixlore.dev>
In-Reply-To: <360835.rc1865057377@nixpkgs.nixlore.dev>
References: <360835@nixpkgs.nixlore.dev> <360835.rc1865057377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360835#discussion_r1874941657
X-GitHub-Login: macaquinyho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/huawei-solar/default.nix b/pkgs/development/python-modules/huawei-solar/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Python library for connecting to Huawei SUN2000 Inverters over Modbus";
> +    homepage = "https://gitlab.com/Emilv2/huawei-solar/";
> +    changelog = "https://gitlab.com/Emilv2/huawei-solar/-/tags/${version}";
> +    maintainers = with maintainers; [ Toomoch ];
> +    license = licenses.agpl3Only;
> +    broken = lib.versionAtLeast python3.pkgs.pymodbus.version "3.7.0";

Done
