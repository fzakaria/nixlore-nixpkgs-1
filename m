From: "PhDyellow" <PhDyellow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ryzen_smu: init at 0.1.5, ryzen_monitor_ng: init at 2.0.5
Date: Sat, 06 Jan 2024 00:58:12 +0000
Message-ID: <271342.rc1443549019@nixpkgs.nixlore.dev>
In-Reply-To: <271342.rc1442521182@nixpkgs.nixlore.dev>
References: <271342@nixpkgs.nixlore.dev> <271342.rc1442521182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271342#discussion_r1443549019
X-GitHub-Login: PhDyellow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/ryzen-smu/default.nix b/pkgs/os-specific/linux/ryzen-smu/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +
> +    license = licenses.gpl2Plus;
> +
> +    maintainers = with maintainers; [ Cryolitia phdyellow ];
> +
> +    platforms = [ "x86_64-linux" ];
> +
> +    mainProgram = "monitor_cpu";

Agree
