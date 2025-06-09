From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miunlocktool: init at 1.5.9
Date: Mon, 09 Jun 2025 07:32:52 +0000
Message-ID: <411647.rc2135201934@nixpkgs.nixlore.dev>
In-Reply-To: <411647.patch.d48bbfa9bbc1@nixpkgs.nixlore.dev>
References: <411647@nixpkgs.nixlore.dev> <411647.patch.d48bbfa9bbc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411647#discussion_r2135201934
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/miunlocktool/package.nix b/pkgs/by-name/mi/miunlocktool/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "Mi Account Unlock Tool";
> +    homepage = "https://github.com/offici5l/MiUnlockTool";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ phodina ];
> +    platforms = lib.platforms.all;

```suggestion
    mainProgram = "";
```

`buildPythonApplication` sets available platforms. Also missing `mainProgram`
