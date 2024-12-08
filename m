From: "macaquinyho" <macaquinyho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant-custom-components.huawei_solar: init at 1.4.1
Date: Sun, 08 Dec 2024 16:16:31 +0000
Message-ID: <360835.rc1874941635@nixpkgs.nixlore.dev>
In-Reply-To: <360835.rc1865056730@nixpkgs.nixlore.dev>
References: <360835@nixpkgs.nixlore.dev> <360835.rc1865056730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360835#discussion_r1874941635
X-GitHub-Login: macaquinyho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/huawei-solar/default.nix b/pkgs/development/python-modules/huawei-solar/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  ];
> +  dependencies = with python3.pkgs; [
> +    backoff
> +    pytz
> +    pymodbus
> +    typing-extensions
> +    pyserial-asyncio
> +  ];

Done in latest commit, builds fine.
