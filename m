From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imgui: 1.90.6 -> 1.91.4
Date: Sun, 20 Oct 2024 00:40:24 +0000
Message-ID: <349885.rc1807542036@nixpkgs.nixlore.dev>
In-Reply-To: <349885.patch.2676fb552f43@nixpkgs.nixlore.dev>
References: <349885@nixpkgs.nixlore.dev> <349885.patch.2676fb552f43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349885#discussion_r1807542036
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/imgui/default.nix b/pkgs/development/libraries/imgui/default.nix
> @@ -70,7 +70,7 @@ stdenv.mkDerivation rec {
>      owner = "ocornut";
>      repo = "imgui";
>      rev = "v${version}";
> -    sha256 = "sha256-FSob6FPfg0tF0n72twA5/moLvEaB251BPkIDJUXhYbg=";
> +    sha256 = "sha256-6j4keBOAzbBDsV0+R4zTNlsltxz2dJDGI43UIrHXDNM=";

```suggestion
    hash = "sha256-6j4keBOAzbBDsV0+R4zTNlsltxz2dJDGI43UIrHXDNM=";
```
