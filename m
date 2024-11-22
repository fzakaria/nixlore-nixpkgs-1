From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etherguard: init at 0.3.5-f5
Date: Fri, 22 Nov 2024 08:01:15 +0000
Message-ID: <354933.rc1853435288@nixpkgs.nixlore.dev>
In-Reply-To: <354933.patch.488a41bcbcd9@nixpkgs.nixlore.dev>
References: <354933@nixpkgs.nixlore.dev> <354933.patch.488a41bcbcd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354933#discussion_r1853435288
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/et/etherguard/package.nix b/pkgs/by-name/et/etherguard/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +    repo = "EtherGuard-VPN";
> +    rev = "v0.3.5-f5";
> +    hash = "sha256-67ocXHf+AN3nyPt4636ZJHGRqWSjkpTiDvU5243urBw=";
> +  };
> +
> +  vendorHash = "sha256-9+zpQ/AhprMMfC4Om64GfQLgms6eluTOB6DdnSTNOlk=";
> +
> +  meta = {

Set platforms = linux or fix
```
# github.com/KusakabeSi/EtherGuard-VPN
./main_edge.go:99:21: undefined: tap.CreateTAP
./main_edge.go:125:77: too many arguments in call to conn.NewDefaultBind
        have (conn.EnabledAf, string, uint32)
        want ()
./main_super.go:155:96: too many arguments in call to conn.NewDefaultBind
        have (conn.EnabledAf, string, uint32)
        want ()
./main_super.go:158:96: too many arguments in call to conn.NewDefaultBind
        have (conn.EnabledAf, string, uint32)
        want ()
```
