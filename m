From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Add YourKit-JavaProfiler
Date: Thu, 04 Jan 2024 07:03:35 +0000
Message-ID: <277811.rc1441404673@nixpkgs.nixlore.dev>
In-Reply-To: <277811.patch.9b6920dedf22@nixpkgs.nixlore.dev>
References: <277811@nixpkgs.nixlore.dev> <277811.patch.9b6920dedf22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277811#discussion_r1441404673
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/yourkit-java/default.nix b/pkgs/development/tools/yourkit-java/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +    exec = "yourkit-java-profiler";
> +    comment = "Award winning, fully featured low overhead profiler for Java EE and Java SE platforms";
> +    desktopName = "YourKit JavaProfiler";
> +    type = "Application";
> +    icon = "yourkit-java-profiler";
> +    terminal = false;
> +    categories = [ "Development" ];
> +    startupWMClass = "yourkit-java-profiler";

```suggestion
    startupWMClass = "YourKit Java Profiler";
```

As above. With this maybe `startupNotify = false` can be removed?
