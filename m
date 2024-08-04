From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] filebrowser: 2.23.0 -> 2.31.0
Date: Sun, 04 Aug 2024 12:57:16 +0000
Message-ID: <326932.rc1703185964@nixpkgs.nixlore.dev>
In-Reply-To: <326932.patch.37389104d7be@nixpkgs.nixlore.dev>
References: <326932@nixpkgs.nixlore.dev> <326932.patch.37389104d7be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326932#discussion_r1703185964
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/filebrowser/default.nix b/pkgs/applications/networking/filebrowser/default.nix
> @@ -55,7 +55,7 @@ buildGoModule rec {
>      description = "Filebrowser is a web application for managing files and directories";
>      homepage = "https://filebrowser.org";
>      license = licenses.asl20;
> -    maintainers = with maintainers; [ nielsegberts ];
> +    maintainers = with maintainers; [ nielsegberts oakenshield ];

Are you formatting this file?

```suggestion
    maintainers = with maintainers; [
      nielsegberts
      oakenshield
   ];
```
