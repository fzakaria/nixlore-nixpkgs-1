From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bark-server: init at 2.1.5
Date: Mon, 28 Oct 2024 14:58:26 +0000
Message-ID: <351743.rc1819227017@nixpkgs.nixlore.dev>
In-Reply-To: <351743.patch.e7d27dc05401@nixpkgs.nixlore.dev>
References: <351743@nixpkgs.nixlore.dev> <351743.patch.e7d27dc05401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351743#discussion_r1819227017
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bark-server/package.nix b/pkgs/by-name/ba/bark-server/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +  versionCheckProgramArg = "-v";
> +
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +
> +  meta = {
> +    description = "Backend of Bark";

```suggestion
    description = "Backend of Bark, an iOS App which allows you to push customed notifications to your iPhone";
```
