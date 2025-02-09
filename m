From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustdesk-flutter: 1.3.2 ->1.3.7
Date: Sun, 09 Feb 2025 18:48:22 +0000
Message-ID: <380265.rc1948168522@nixpkgs.nixlore.dev>
In-Reply-To: <380265.patch.8a4fbb958246@nixpkgs.nixlore.dev>
References: <380265@nixpkgs.nixlore.dev> <380265.patch.8a4fbb958246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380265#discussion_r1948168522
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rustdesk-flutter/ffigen/default.nix b/pkgs/by-name/ru/rustdesk-flutter/ffigen/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +buildDartApplication rec {
> +  pname = "ffigen";
> +  version = "8.0.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "dart-lang";
> +    repo = "native";
> +    rev = "ffigen-v${version}";

Nit:
```suggestion
    tag = "ffigen-v${version}";
```
