From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vtsls: init at 0.2.6
Date: Wed, 09 Oct 2024 19:04:36 +0000
Message-ID: <347284.rc1794069940@nixpkgs.nixlore.dev>
In-Reply-To: <347284.patch.3ff18d4c4bb9@nixpkgs.nixlore.dev>
References: <347284@nixpkgs.nixlore.dev> <347284.patch.3ff18d4c4bb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347284#discussion_r1794069940
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vt/vtsls/package.nix b/pkgs/by-name/vt/vtsls/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "LSP wrapper for typescript extension of vscode.";
> +    homepage = "https://github.com/yioneko/vtsls";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ kuglimon ];
> +    mainProgram = "bin/vtsls";

```suggestion
    mainProgram = "vtsls";
```
