From: "evris99" <evris99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] appflowy: 0.7.1 -> 0.8.6
Date: Thu, 12 Dec 2024 23:03:00 +0000
Message-ID: <351509.rc1883005696@nixpkgs.nixlore.dev>
In-Reply-To: <351509.patch.83376d1256d3@nixpkgs.nixlore.dev>
References: <351509@nixpkgs.nixlore.dev> <351509.patch.83376d1256d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351509#discussion_r1883005696
X-GitHub-Login: evris99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/appflowy/package.nix b/pkgs/by-name/ap/appflowy/package.nix
> @@ -17,11 +17,11 @@ let
> [...]
>          urlSuffix = "linux-x86_64.tar.gz";
> -        hash = "sha256-fn1UK8+7+vFL4nTnnRbfjCgttVYSw6pmmqabeHqTY3g=";
> +        hash = "sha256-+8uHp4YkW/G2C618QPcd28zidvY3cLJuhZoSyIHRlDE=";
>        };
>        x86_64-darwin = {
>          urlSuffix = "macos-universal.zip";
> -        hash = "sha256-MoK6GlGmRVRp6feH8hab4CYpP4bXJN3XH7eHHSnhpS4=";
> +        hash = "sha256-E4H6wLvb8ezxJaGxt9njvEjNY4jAJIx5agwVjqnTH1Y=";

Update to latest version
```suggestion
        hash = "sha256-lIxySROvdK8wCrBkN79ZMyVj3CWh3mGenuz6UDGDQf4=";
```
