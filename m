From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oatmeal: init at 0.12.3
Date: Sat, 30 Dec 2023 06:07:15 +0000
Message-ID: <277622.rc1438477623@nixpkgs.nixlore.dev>
In-Reply-To: <277622.patch.02ceee1e4b75@nixpkgs.nixlore.dev>
References: <277622@nixpkgs.nixlore.dev> <277622.patch.02ceee1e4b75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277622#discussion_r1438477623
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oa/oatmeal/package.nix b/pkgs/by-name/oa/oatmeal/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +    mkdir -p $out/share/doc/oatmeal/copyright
> +    cp LICENSE $out/share/doc/oatmeal/copyright/
> +    cp THIRDPARTY.html $out/share/doc/oatmeal/copyright/
> +    installManPage ./manpages/oatmeal.1.gz
> +    installShellCompletion ./completions/*
> +  '';
> +
> +  system = system;

```suggestion
```
I am not sure if this is needed.
