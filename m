From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vaultwarden: 1.33.2 -> 1.34.1
Date: Tue, 27 May 2025 23:13:20 +0000
Message-ID: <411444.rc2110487725@nixpkgs.nixlore.dev>
In-Reply-To: <411444.patch.88fdea3a79e4@nixpkgs.nixlore.dev>
References: <411444@nixpkgs.nixlore.dev> <411444.patch.88fdea3a79e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411444#discussion_r2110487725
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vaultwarden/webvault.nix b/pkgs/by-name/va/vaultwarden/webvault.nix
> @@ -2,43 +2,23 @@
> [...]
>    src = fetchFromGitHub {
> -    owner = "bitwarden";
> -    repo = "clients";
> -    rev = "web-v${lib.removeSuffix suffix version}";
> -    hash = "sha256-Bq133V8CsDMnLeaKrW5JmLTGRaZVLRbp+tTgG725tqE=";
> +    owner = "vaultwarden";
> +    repo = "vw_web_builds";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
