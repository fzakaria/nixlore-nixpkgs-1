From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotultimate: init at 2025.2.4
Date: Wed, 06 Nov 2024 16:29:24 +0000
Message-ID: <348402.rc1831364556@nixpkgs.nixlore.dev>
In-Reply-To: <348402@nixpkgs.nixlore.dev>
References: <348402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348402#discussion_r1831364556
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/dotultimate/dotmemory.nix b/pkgs/development/tools/misc/dotultimate/dotmemory.nix
> @@ -0,0 +1,38 @@
> [...]
> +  };
> +
> +  iconHolder = "JetBrains.dotMemory.Standalone.Avalonia.exe";
> +
> +  meta = with lib; {
> +    homepage = "https://www.jetbrains.com/dotmemory";
> +    description = "The .NET Memory Profiler";
> +    maintainers = with maintainers; [ js6pak ];

```suggestion
  meta = {
    homepage = "https://www.jetbrains.com/dotmemory";
    description = ".NET Memory Profiler";
    maintainers = with lib.maintainers; [ js6pak ];
```
