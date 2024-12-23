From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dnspy: init at 6.5.1
Date: Mon, 23 Dec 2024 23:12:28 +0000
Message-ID: <348390.rc1896193135@nixpkgs.nixlore.dev>
In-Reply-To: <348390.patch.807bc798a713@nixpkgs.nixlore.dev>
References: <348390@nixpkgs.nixlore.dev> <348390.patch.807bc798a713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348390#discussion_r1896193135
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dn/dnspy/package.nix b/pkgs/by-name/dn/dnspy/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +        "Extensions/dnSpy.AsmEditor/dnSpy.AsmEditor.csproj"
> +        "Extensions/dnSpy.BamlDecompiler/dnSpy.BamlDecompiler.csproj"
> +        "Extensions/dnSpy.Debugger/dnSpy.Debugger/dnSpy.Debugger.csproj"
> +        "Extensions/dnSpy.Debugger/dnSpy.Debugger.DotNet/dnSpy.Debugger.DotNet.csproj"
> +        "Extensions/dnSpy.Debugger/dnSpy.Debugger.DotNet.CorDebug/dnSpy.Debugger.DotNet.CorDebug.csproj"
> +        "Extensions/dnSpy.Debugger/dnSpy.Debugger.DotNet.Mono/dnSpy.Debugger.DotNet.Mono.csproj"
> +        "Extensions/dnSpy.Scripting.Roslyn/dnSpy.Scripting.Roslyn.csproj"
> +      ];

Are all of these really needed? Aren't they included by each other?
