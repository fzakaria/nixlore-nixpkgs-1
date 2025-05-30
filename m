From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] libgourou: 0.8.2 -> 0.8.7
Date: Fri, 30 May 2025 22:23:57 +0000
Message-ID: <411429.rc2116812729@nixpkgs.nixlore.dev>
In-Reply-To: <411429.patch.6d6550b6c496@nixpkgs.nixlore.dev>
References: <411429@nixpkgs.nixlore.dev> <411429.patch.6d6550b6c496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411429#discussion_r2116812729
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/up/updfparser/package.nix b/pkgs/by-name/up/updfparser/package.nix
> @@ -6,13 +6,12 @@
>  
>  stdenv.mkDerivation rec {
>    name = "updfparser";
> -  version = "unstable-2023-08-08";
> -  rev = "c5ce75b9eea8ebb2746b13eeb0f335813c615115";
> +  version = "unstable-2024-03-24";

```suggestion
  version = "0-unstable-2024-03-24";
```
Since recently all versions must start with a digit. In case the package never had a stable release, `0` is preferred
