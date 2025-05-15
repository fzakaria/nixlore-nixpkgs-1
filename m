From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] update nushellPlugins to match with nushell upgrade
Date: Thu, 15 May 2025 20:05:52 +0000
Message-ID: <403092.rc2091883508@nixpkgs.nixlore.dev>
In-Reply-To: <403092.patch.a254a50072cc@nixpkgs.nixlore.dev>
References: <403092@nixpkgs.nixlore.dev> <403092.patch.a254a50072cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403092#discussion_r2091883508
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/nushell/plugins/units.nix b/pkgs/shells/nushell/plugins/units.nix
> @@ -11,16 +11,16 @@
> [...]
>    pname = "nushell_plugin_units";
> -  version = "0.1.5";
> +  version = "0.1.6";
>  
>    src = fetchFromGitHub {
>      repo = "nu_plugin_units";
>      owner = "JosephTLyons";
>      rev = "v${version}";

```suggestion
    tag = "v${version}";
```
