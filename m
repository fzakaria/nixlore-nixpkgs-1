From: "l1npengfih" <l1npengfih@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rzls: init at 9.0.0-preview.25052.3
Date: Tue, 07 Jan 2025 23:22:40 +0000
Message-ID: <371923.rc1906151036@nixpkgs.nixlore.dev>
In-Reply-To: <371923.patch.9c4e6fa05f00@nixpkgs.nixlore.dev>
References: <371923@nixpkgs.nixlore.dev> <371923.patch.9c4e6fa05f00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371923#discussion_r1906151036
X-GitHub-Login: l1npengfih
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

Descriptions should not be complete sentences and should be phrases that fill the blank in "<package> is a/an/the ____"
