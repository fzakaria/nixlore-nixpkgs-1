From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: 1.85.2 -> 1.86.0
Date: Wed, 07 Feb 2024 16:54:52 +0000
Message-ID: <285572.c1932477522@nixpkgs.nixlore.dev>
In-Reply-To: <285572@nixpkgs.nixlore.dev>
References: <285572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285572#issuecomment-1932477522
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@K900 have ran into the following issue, can you confirm if it already existed or not?

```
2024-02-07 13:54:19.525 [error] CodeExpectedError: cannot open file:///file%3A/home/ggg/Git/GGG-KILLER/SimpleCompiler/src/SimpleCompiler/MIR/Optimizations/Inliner.cs. Detail: Unable to read file '/file:/home/ggg/Git/GGG-KILLER/SimpleCompiler/src/SimpleCompiler/MIR/Optimizations/Inliner.cs' (Error: Unable to resolve nonexistent file '/file:/home/ggg/Git/GGG-KILLER/SimpleCompiler/src/SimpleCompiler/MIR/Optimizations/Inliner.cs')
    at r.$tryOpenDocument (vscode-file://vscode-app/nix/store/nlf8ql0bss1cf5cyv39849zmnzmkjqvz-vscode-1.86.0/lib/vscode/resources/app/out/vs/workbench/workbench.desktop.main.js:2197:62910) roslyn.client.completionComplexEdit {"value":"ms-dotnettools.csharp","_lower":"ms-dotnettools.csharp"}
2024-02-07 13:54:19.525 [error] CodeExpectedError: cannot open file:///file%3A/home/ggg/Git/GGG-KILLER/SimpleCompiler/src/SimpleCompiler/MIR/Optimizations/Inliner.cs. Detail: Unable to read file '/file:/home/ggg/Git/GGG-KILLER/SimpleCompiler/src/SimpleCompiler/MIR/Optimizations/Inliner.cs' (Error: Unable to resolve nonexistent file '/file:/home/ggg/Git/GGG-KILLER/SimpleCompiler/src/SimpleCompiler/MIR/Optimizations/Inliner.cs')
    at r.$tryOpenDocument (vscode-file://vscode-app/nix/store/nlf8ql0bss1cf5cyv39849zmnzmkjqvz-vscode-1.86.0/lib/vscode/resources/app/out/vs/workbench/workbench.desktop.main.js:2197:62910) roslyn.client.completionComplexEdit undefined
```
