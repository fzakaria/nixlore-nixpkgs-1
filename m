From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yaziPlugins.torrent-preview init at 0-unstable-2025-05-22
Date: Tue, 09 Sep 2025 10:34:12 +0000
Message-ID: <409954.rc2332992613@nixpkgs.nixlore.dev>
In-Reply-To: <409954.patch.497bdf608332@nixpkgs.nixlore.dev>
References: <409954@nixpkgs.nixlore.dev> <409954.patch.497bdf608332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409954#discussion_r2332992613
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yazi/plugins/torrent-preview/default.nix b/pkgs/by-name/ya/yazi/plugins/torrent-preview/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    owner = "kirasok";
> +    repo = "torrent-preview.yazi";
> +    rev = "4ca5996a8264457cbefff8e430acfca4900a0453";
> +    hash = "sha256-vaeOdNa56wwzBV6DgJjprRlrAcz2yGUYsOveTJKFv6M=";
> +  };
> +
> +  meta = {
> +    description = "yazi plugin to preview bittorrent files";

```suggestion
    description = "Yazi plugin to preview bittorrent files";
```
