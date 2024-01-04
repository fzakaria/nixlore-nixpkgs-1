From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ryzen_smu: init at 0.1.5, ryzen_monitor_ng: init at 2.0.5
Date: Thu, 04 Jan 2024 05:43:49 +0000
Message-ID: <271342.rc1441361686@nixpkgs.nixlore.dev>
In-Reply-To: <271342.rc1441309174@nixpkgs.nixlore.dev>
References: <271342@nixpkgs.nixlore.dev> <271342.rc1441309174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271342#discussion_r1441361686
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/ryzen-monitor-ng/default.nix b/pkgs/os-specific/linux/ryzen-monitor-ng/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    mv ./src/ryzen_monitor $out/bin
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "Access Ryzen SMU information exposed by the ryzen_smu driver";
> +    homepage = "https://github.com/mann1x/ryzen_monitor_ng";

> leogx9r is not an author of `ryzen_monitor_ng`. It's a very confusing network of repos : )

so sorry……my fault
