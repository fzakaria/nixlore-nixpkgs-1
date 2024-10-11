From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vpp: init at 24.06
Date: Fri, 11 Oct 2024 19:10:00 +0000
Message-ID: <346281.rc1797334668@nixpkgs.nixlore.dev>
In-Reply-To: <346281.patch.54c14e4e858f@nixpkgs.nixlore.dev>
References: <346281@nixpkgs.nixlore.dev> <346281.patch.54c14e4e858f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346281#discussion_r1797334668
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vp/vpp/package.nix b/pkgs/by-name/vp/vpp/package.nix
> @@ -0,0 +1,141 @@
> [...]
> +    [
> +      cmake
> +      pkg-config
> +    ]
> +    ++ lib.optionals enableDpdk [
> +      # dpdk plugin
> +      dpdk'
> +    ]

```suggestion
    ++ lib.optional enableDpdk dpdk'
```
