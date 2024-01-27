From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] presenterm: 0.4.1 -> 0.5.0
Date: Sat, 27 Jan 2024 02:46:25 +0000
Message-ID: <284139.rc1468284136@nixpkgs.nixlore.dev>
In-Reply-To: <284139.patch.b2b16180e200@nixpkgs.nixlore.dev>
References: <284139@nixpkgs.nixlore.dev> <284139.patch.b2b16180e200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284139#discussion_r1468284136
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/presenterm/package.nix b/pkgs/by-name/pr/presenterm/package.nix
> @@ -6,20 +6,20 @@
> [...]
> +  version = "0.5.0";
>  
>    src = fetchFromGitHub {
>      owner = "mfontanini";
>      repo = "presenterm";
>      rev = "refs/tags/v${version}";
> -    hash = "sha256-OHp/qbuaZ7uVydKGnSiBR5KQGdf8rWQQWRHrka+PI1M=";
> +    hash = "sha256-WdyGpJCCBez7CRrkgJHb5BL3UMwgPiCoYU2xVS2x+cU=";

```suggestion
    hash = "sha256-VAcK02dbtuTGn+lPu1vb/wAkroHuHqsU2KYHBiP2Org=";
```

Probably also need to update `cargoHash`.
