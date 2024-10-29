From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] manicode: init at 1.0.94
Date: Tue, 29 Oct 2024 03:53:01 +0000
Message-ID: <350352.rc1820046141@nixpkgs.nixlore.dev>
In-Reply-To: <350352.patch.339eb4e65bf1@nixpkgs.nixlore.dev>
References: <350352@nixpkgs.nixlore.dev> <350352.patch.339eb4e65bf1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350352#discussion_r1820046141
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/manicode/package.nix b/pkgs/by-name/ma/manicode/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  passthru.updateScript = ./update.sh;
> +
> +  meta = with lib; {
> +    description = "Use natural language to edit your codebase and run commands from your terminal faster";
> +    homepage = "https://manicode.ai";
> +    downloadPage = "https://www.npmjs.com/package/manicode";
> +    license = licenses.mit;
> +    maintainers = [ maintainers.malo ];

```suggestion
  meta = {
    description = "Use natural language to edit your codebase and run commands from your terminal faster";
    homepage = "https://manicode.ai";
    downloadPage = "https://www.npmjs.com/package/manicode";
    license = lib.licenses.mit;
    maintainers = [ lib.maintainers.malo ];
```

Also missing `mainProgram`
