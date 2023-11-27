From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] todoist-electron: 8.9.3 -> 8.10.1
Date: Mon, 27 Nov 2023 20:01:39 +0000
Message-ID: <267602.rc1406683577@nixpkgs.nixlore.dev>
In-Reply-To: <267602.patch.9cf0738eaf72@nixpkgs.nixlore.dev>
References: <267602@nixpkgs.nixlore.dev> <267602.patch.9cf0738eaf72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267602#discussion_r1406683577
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/todoist-electron/default.nix b/pkgs/applications/misc/todoist-electron/default.nix
> @@ -28,7 +29,6 @@ in appimageTools.wrapAppImage {
>  
>    extraInstallCommands = ''
>      # Add desktop convencience stuff

```suggestion
    # Add desktop convencience stuff
    mv $out/bin/"$name" $out/bin/${pname}
```
