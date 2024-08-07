From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] ringboard: init at 0.5.1
Date: Wed, 07 Aug 2024 16:41:50 +0000
Message-ID: <332914.rc1707422804@nixpkgs.nixlore.dev>
In-Reply-To: <332914@nixpkgs.nixlore.dev>
References: <332914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332914#discussion_r1707422804
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/ringboard/package.nix b/pkgs/by-name/ri/ringboard/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  passthru = {
> +    updateScript = nix-update-script { };
> +    tests = testers.testVersion { package = ringboard; };
> +  };
> +
> +  meta = {
> +    description = "a clipboard manager for Linux";

According to the [recommendations for meta attributes](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes) description should
* not start with an article
* start with a capital letter
```suggestion
    description = "Clipboard manager for Linux";
```
