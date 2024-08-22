From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [release-24.05] zed-editor: remove package
Date: Thu, 22 Aug 2024 16:10:05 +0000
Message-ID: <336568.rc1727436523@nixpkgs.nixlore.dev>
In-Reply-To: <336568.patch.213edbbcfed0@nixpkgs.nixlore.dev>
References: <336568@nixpkgs.nixlore.dev> <336568.patch.213edbbcfed0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336568#discussion_r1727436523
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1408,6 +1408,7 @@ mapAliases ({
>    ### Z ###
>  
>    zabbix40 = throw "'zabbix40' has been removed as it has reached end of life"; # Added 2024-01-07
> +  zed-editor = throw "The version of 'zed-editor' previously in nixos-24.05 is outdated and should not be used. Please install zed from a more recent nixpkgs channel.";

```suggestion
  zed-editor = throw "The version of 'zed-editor' previously in nixos-24.05 is outdated and should not be used. Please install it from a more recent nixpkgs channel.";
```

`zed` is a different package I am afraid
