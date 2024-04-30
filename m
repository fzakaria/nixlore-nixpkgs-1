From: "DanNixon" <DanNixon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana-kiosk: init at 1.0.6
Date: Tue, 30 Apr 2024 08:52:38 +0000
Message-ID: <307952.rc1584388085@nixpkgs.nixlore.dev>
In-Reply-To: <307952.patch.8553d4453681@nixpkgs.nixlore.dev>
References: <307952@nixpkgs.nixlore.dev> <307952.patch.8553d4453681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307952#discussion_r1584388085
X-GitHub-Login: DanNixon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grafana-kiosk/package.nix b/pkgs/by-name/gr/grafana-kiosk/package.nix
> @@ -0,0 +1,23 @@
> [...]
> +    hash = "sha256-KXEbhRFD++VeVI1Fbrai+IYb3lyGKs+plYPoKIZD0JM=";
> +  };
> +
> +  vendorHash = "sha256-sXaxyPNuHDUOkYcWYm94YvJmr1mGe4HdzttWrNSK2Pw=";
> +
> +  meta = with lib; {
> +    description = "Kiosk Utility for Grafana";
> +    homepage = "https://github.com/grafa/grafana-kiosk";

```suggestion
    homepage = "https://github.com/grafana/grafana-kiosk";
```
