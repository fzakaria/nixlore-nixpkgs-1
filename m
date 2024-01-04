From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Add YourKit-JavaProfiler
Date: Thu, 04 Jan 2024 07:05:23 +0000
Message-ID: <277811.rc1441405690@nixpkgs.nixlore.dev>
In-Reply-To: <277811.patch.9b6920dedf22@nixpkgs.nixlore.dev>
References: <277811@nixpkgs.nixlore.dev> <277811.patch.9b6920dedf22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277811#discussion_r1441405690
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/yourkit-java/default.nix b/pkgs/development/tools/yourkit-java/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +            else if system == "aarch64=linux" then "arm64"
> +            else throw "Unsupported system";
> +
> +  desktopItem = makeDesktopItem {
> +    name = "Yourkit JavaProfiler";
> +    exec = "yourkit-java-profiler";
> +    comment = "Award winning, fully featured low overhead profiler for Java EE and Java SE platforms";
> +    desktopName = "YourKit JavaProfiler";

```suggestion
    desktopName = "YourKit Java Profiler";
```
