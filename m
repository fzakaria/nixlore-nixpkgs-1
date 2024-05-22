From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-butler: init at 0.11.7
Date: Wed, 22 May 2024 09:21:01 +0000
Message-ID: <311361.rc1609608611@nixpkgs.nixlore.dev>
In-Reply-To: <311361.patch.f19fc0788623@nixpkgs.nixlore.dev>
References: <311361@nixpkgs.nixlore.dev> <311361.patch.f19fc0788623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311361#discussion_r1609608611
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-butler/package.nix b/pkgs/by-name/gi/git-butler/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +  meta = {
> +    description =
> +      "A Git client for simultaneous branches on top of your existing workflow.";
> +    mainProgram = "git-butler";
> +    homepage = "https://gitbutler.com/";
> +    changelog =
> +      "https://discord.com/channels/1060193121130000425/1183737922785116161";
> +    platforms = [ "aarch64-darwin" "x86_64-darwin" "x86_64-linux" ];

```suggestion
    platforms = lib.platforms.unix;
```
Is there any specific UNIX platform on which you know it not to work?
