From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-ext-applet-minimon: init at 0.8.0
Date: Fri, 08 Aug 2025 22:21:30 +0000
Message-ID: <422072.rc2264073679@nixpkgs.nixlore.dev>
In-Reply-To: <422072.patch.8acd25098a32@nixpkgs.nixlore.dev>
References: <422072@nixpkgs.nixlore.dev> <422072.patch.8acd25098a32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422072#discussion_r2264073679
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-ext-applet-minimon/package.nix b/pkgs/by-name/co/cosmic-ext-applet-minimon/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "cosmic-utils";
> +    repo = "minimon-applet";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-v7sMp9QAPRPlUM207670aQlikPW6r69ygzNRnXBLwTg=";
> +  };
> +
> +  useFetchCargoVendor = true;

```suggestion
```
this outdate
