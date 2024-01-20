From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update fceux from v2.6.4 to v2.6.6.
Date: Sat, 20 Jan 2024 21:27:30 +0000
Message-ID: <282415.rc1460671101@nixpkgs.nixlore.dev>
In-Reply-To: <282415.patch.66abf4c62b53@nixpkgs.nixlore.dev>
References: <282415@nixpkgs.nixlore.dev> <282415.patch.66abf4c62b53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282415#discussion_r1460671101
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/fceux/default.nix b/pkgs/applications/emulators/fceux/default.nix
> @@ -12,13 +12,13 @@
> [...]
> +  version = "v2.6.6";
>  
>    src = fetchFromGitHub {
>      owner = "TASEmulators";
>      repo = "fceux";
> -    rev = "fceux-${finalAttrs.version}";
> -    hash = "sha256-Q6r/iBlmi0z40+U6OLZCahS0io4IBBGZMP1mJH7szRM=";
> +    rev = "${finalAttrs.version}";

```suggestion
    rev = "v${finalAttrs.version}";
```
