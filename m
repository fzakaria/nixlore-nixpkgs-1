From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sweet-folders: unstable-2023-03-18 -> 0-unstable-2025-02-15
Date: Sat, 15 Feb 2025 19:50:52 +0000
Message-ID: <382287.rc1957181377@nixpkgs.nixlore.dev>
In-Reply-To: <382287.patch.3f0ca40045e9@nixpkgs.nixlore.dev>
References: <382287@nixpkgs.nixlore.dev> <382287.patch.3f0ca40045e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382287#discussion_r1957181377
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/sweet-folders/package.nix b/pkgs/by-name/sw/sweet-folders/package.nix
> @@ -6,13 +6,13 @@
>  
>  stdenvNoCC.mkDerivation {
>    pname = "sweet-folders";
> -  version = "unstable-2023-03-18";
> +  version = "unstable-2025-02-15";

```suggestion
  version = "0-unstable-2025-02-15";
```
