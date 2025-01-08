From: "tris203" <tris203@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rzls: init at 9.0.0-preview.25052.3
Date: Wed, 08 Jan 2025 08:57:56 +0000
Message-ID: <371923.rc1906831796@nixpkgs.nixlore.dev>
In-Reply-To: <371923.rc1906151036@nixpkgs.nixlore.dev>
References: <371923@nixpkgs.nixlore.dev> <371923.rc1906151036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371923#discussion_r1906831796
X-GitHub-Login: tris203
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rz/rzls/package.nix b/pkgs/by-name/rz/rzls/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +        ''${dotnetFlags[@]}
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    homepage = "https://github.com/dotnet/vscode-csharp";
> +    description = ''

where is that documentation? I have since found this, but that doesn't seem to agree, but I want to make sure that I get the wording right

https://github.com/NixOS/nixpkgs/blob/73a667ff6a0326f8cfb99206415bab577a5dcbf5/pkgs/README.md?plain=1#L401C2-L411C5
