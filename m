From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-zulip-bridge: init at 0.4.1
Date: Wed, 11 Sep 2024 16:47:18 +0000
Message-ID: <337953.rc1755160575@nixpkgs.nixlore.dev>
In-Reply-To: <337953.patch.032ac734392b@nixpkgs.nixlore.dev>
References: <337953@nixpkgs.nixlore.dev> <337953.patch.032ac734392b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337953#discussion_r1755160575
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -18065,6 +18065,8 @@ self: super: with self; {
>  
>    zulip = callPackage ../development/python-modules/zulip { };
>  
> +  zulip-emoji-mapping = callPackage ../development/python-modules/zulip-emoji-mapping { };
> +

```suggestion
```
pkgs/by-name is the only location you need. We're going to remove the Python module.
