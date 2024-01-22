From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youplot: init at 0.4.5
Date: Mon, 22 Jan 2024 17:25:27 +0000
Message-ID: <282952.rc1462181745@nixpkgs.nixlore.dev>
In-Reply-To: <282952@nixpkgs.nixlore.dev>
References: <282952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282952#discussion_r1462181745
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -41832,6 +41832,8 @@ with pkgs;
>      inherit (gst_all_1) gstreamer gst-plugins-base;
>    };
>  
> +  youplot = callPackage ../tools/graphics/youplot { };

```suggestion
```
