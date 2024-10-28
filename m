From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opera-proxy: init at 1.4.2
Date: Mon, 28 Oct 2024 22:07:51 +0000
Message-ID: <335819.rc1819834684@nixpkgs.nixlore.dev>
In-Reply-To: <335819.patch.4e6da5fd35a5@nixpkgs.nixlore.dev>
References: <335819@nixpkgs.nixlore.dev> <335819.patch.4e6da5fd35a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335819#discussion_r1819834684
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opera-proxy/package.nix b/pkgs/by-name/op/opera-proxy/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +  ];
> +
> +  meta = {
> +    description = "Standalone client for proxies of Opera VPN";

```suggestion
    description = "Standalone Opera VPN client";
```
