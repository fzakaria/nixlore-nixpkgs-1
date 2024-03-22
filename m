From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-dotnettools.csdevkit: init at 1.4.28
Date: Fri, 22 Mar 2024 19:08:54 +0000
Message-ID: <295101.rc1536069596@nixpkgs.nixlore.dev>
In-Reply-To: <295101.patch.42592a7c7856@nixpkgs.nixlore.dev>
References: <295101@nixpkgs.nixlore.dev> <295101.patch.42592a7c7856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295101#discussion_r1536069596
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/ms-dotnettools.csdevkit/default.nix b/pkgs/applications/editors/vscode/extensions/ms-dotnettools.csdevkit/default.nix
> @@ -0,0 +1,117 @@
> [...]
> +    (bin: ''
> +      patchelf_common "${bin}"
> +    '')
> +    extInfo.binaries));
> +
> +  meta = {
> +    changelog = "https://marketplace.visualstudio.com/items/ms-dotnettools.csdevkit/changelog";
> +    description = "Official C# extension from Microsoft";

```suggestion
    description = "A Visual Studio Code extension for C# from Microsoft";
```
