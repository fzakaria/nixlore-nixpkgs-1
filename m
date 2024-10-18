From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nagiosPlugins.check_interfaces: init at 1.4.4
Date: Fri, 18 Oct 2024 23:00:03 +0000
Message-ID: <349568.rc1807081160@nixpkgs.nixlore.dev>
In-Reply-To: <349568.patch.8cb3e2adf522@nixpkgs.nixlore.dev>
References: <349568@nixpkgs.nixlore.dev> <349568.patch.8cb3e2adf522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349568#discussion_r1807081160
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/nagios-plugins/check_interfaces/default.nix b/pkgs/servers/monitoring/nagios-plugins/check_interfaces/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  };
> +
> +  meta = with lib; {
> +    changelog = "https://github.com/NETWAYS/check_interfaces/releases/tag/v${version}";
> +    description = "Icinga check plugin for network hardware interfaces";
> +    homepage = "https://github.com/NETWAYS/check_interfaces/";
> +    license = with licenses; [ gpl2Only ];
> +    platforms = with platforms; unix;

```suggestion
    platforms = platforms.unix;
```
