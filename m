From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atlassian-jira: 9.13.0 -> 9.17.1
Date: Sat, 03 Aug 2024 10:04:21 +0000
Message-ID: <331921.rc1702668847@nixpkgs.nixlore.dev>
In-Reply-To: <331921.patch.e3a2f5fa37cf@nixpkgs.nixlore.dev>
References: <331921@nixpkgs.nixlore.dev> <331921.patch.e3a2f5fa37cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331921#discussion_r1702668847
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/atlassian/jira.nix b/pkgs/servers/atlassian/jira.nix
> @@ -8,11 +8,11 @@
> [...]
>    pname = "atlassian-jira";
> -  version = "9.13.0";
> +  version = "9.17.1";
>  
>    src = fetchurl {
>      url = "https://product-downloads.atlassian.com/software/jira/downloads/atlassian-jira-software-${version}.tar.gz";
> -    sha256 = "sha256-WKb43gb8VUhnmm+Jvh7w/MHbyJVrYnxkpqfPk5hQk/w=";
> +    sha256 = "sha256-hSwPVYIN1/BG6d8UepopLEMExjwDg/w/Bwj9k27nmDQ=";

```suggestion
    hash = "sha256-hSwPVYIN1/BG6d8UepopLEMExjwDg/w/Bwj9k27nmDQ=";
```
