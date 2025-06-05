From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: adjust meta descriptions to avoid definite or indefinite articles
Date: Thu, 05 Jun 2025 00:08:09 +0000
Message-ID: <414083.rc2127663416@nixpkgs.nixlore.dev>
In-Reply-To: <414083.patch.22b88ba79d8f@nixpkgs.nixlore.dev>
References: <414083@nixpkgs.nixlore.dev> <414083.patch.22b88ba79d8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414083#discussion_r2127663416
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dotnet-ef/package.nix b/pkgs/by-name/do/dotnet-ef/package.nix
> @@ -7,7 +7,7 @@ buildDotnetGlobalTool {
>    nugetHash = "sha256-Mu+MlsjH/qa4kMb7z/TuG1lSVSKPX9j9S4mJLVRZ2+E=";
>  
>    meta = {
> -    description = "The Entity Framework Core tools help with design-time development tasks.";
> +    description = "Entity Framework Core tools help with design-time development tasks";

```suggestion
    description = "Tools that help with design-time development tasks";
```
