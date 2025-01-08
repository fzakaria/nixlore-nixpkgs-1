From: "tris203" <tris203@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rzls: init at 9.0.0-preview.25052.3
Date: Wed, 08 Jan 2025 15:21:10 +0000
Message-ID: <371923.rc1907363226@nixpkgs.nixlore.dev>
In-Reply-To: <371923.rc1906842551@nixpkgs.nixlore.dev>
References: <371923@nixpkgs.nixlore.dev> <371923.rc1906842551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371923#discussion_r1907363226
X-GitHub-Login: tris203
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rz/rzls/package.nix b/pkgs/by-name/rz/rzls/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    homepage = "https://github.com/dotnet/vscode-csharp";
> +    description = ''
> +      Razor is a markup syntax for adding server-side logic to web pages. This package
> +            contains a Razor language server.'';

updated
