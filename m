From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] homepage-dashboard: support local icons
Date: Sun, 25 Feb 2024 09:59:13 +0000
Message-ID: <291208.rc1501785954@nixpkgs.nixlore.dev>
In-Reply-To: <291208.patch.309e8bc547ff@nixpkgs.nixlore.dev>
References: <291208@nixpkgs.nixlore.dev> <291208.patch.309e8bc547ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291208#discussion_r1501785954
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/homepage-dashboard/default.nix b/pkgs/servers/homepage-dashboard/default.nix
> @@ -9,8 +9,23 @@
>  , fetchpatch
>  , makeBinaryWrapper
>  , nixosTests
> +, enableLocalIcons ? true

```suggestion
, enableLocalIcons ? false
```
