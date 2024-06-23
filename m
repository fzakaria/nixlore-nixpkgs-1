From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuba: 0.7.2 -> 0.8.1
Date: Sun, 23 Jun 2024 04:46:18 +0000
Message-ID: <321736.rc1649903182@nixpkgs.nixlore.dev>
In-Reply-To: <321736.patch.0506fb140b8b@nixpkgs.nixlore.dev>
References: <321736@nixpkgs.nixlore.dev> <321736.patch.0506fb140b8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321736#discussion_r1649903182
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tuba/default.nix b/pkgs/applications/misc/tuba/default.nix
> @@ -23,17 +23,20 @@
>  , libspelling
>  , icu
>  , gst_all_1
> +, clapper
> +, clapperSupport? true

```suggestion
, clapperSupport? false
```

Let's make it disabled by default then
