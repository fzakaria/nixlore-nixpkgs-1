From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sidekick: init at 0.6.6
Date: Tue, 05 Nov 2024 15:21:32 +0000
Message-ID: <353505.rc1829547073@nixpkgs.nixlore.dev>
In-Reply-To: <353505.patch.092fef0ac8b6@nixpkgs.nixlore.dev>
References: <353505@nixpkgs.nixlore.dev> <353505.patch.092fef0ac8b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353505#discussion_r1829547073
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sidekick/package.nix b/pkgs/by-name/si/sidekick/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  '';
> +
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +
> +  meta = {
> +    description = "A command-line tool designed to simplify the process of deploying and managing applications on a VPS";

```suggestion
    description = "Command-line tool designed to simplify the process of deploying and managing applications on a VPS";
```
