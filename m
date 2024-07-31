From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-autoshare: init at 1.0.0b6
Date: Wed, 31 Jul 2024 12:09:06 +0000
Message-ID: <310093.rc1698400032@nixpkgs.nixlore.dev>
In-Reply-To: <310093.patch.2ac5ea7729f4@nixpkgs.nixlore.dev>
References: <310093@nixpkgs.nixlore.dev> <310093.patch.2ac5ea7729f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310093#discussion_r1698400032
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-autoshare/package.nix b/pkgs/by-name/gi/git-autoshare/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  makeWrapperArgs = [
> +    "--set-default GIT_AUTOSHARE_GIT_BIN ${lib.getExe git}"
> +  ];
> +
> +  pythonImportsCheck = [ "git_autoshare" ];
> +  meta = with lib; {
> +    changelog = "https://github.com/acsone/git-autoshare/releases/tag/${version}";
> +    description = "Git clone wrapper that automatically uses --reference to save disk space and download time.";

*Not end with a period (or any punctuation for that matter).*
> https://github.com/NixOS/nixpkgs/tree/master/pkgs#meta-attributes

```suggestion
    description = "Git clone wrapper that automatically uses --reference to save disk space and download time";
```
