From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] winbox4: init at 4.0beta9
Date: Sat, 14 Sep 2024 07:20:59 +0000
Message-ID: <338351.rc1759686548@nixpkgs.nixlore.dev>
In-Reply-To: <338351.rc1759683301@nixpkgs.nixlore.dev>
References: <338351@nixpkgs.nixlore.dev> <338351.rc1759683301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338351#discussion_r1759686548
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/winbox4/package.nix b/pkgs/by-name/wi/winbox4/package.nix
> @@ -0,0 +1,110 @@
> [...]
> +    '';
> +  };
> +
> +  meta = {
> +    description = "Graphical configuration utility for RouterOS-based devices";
> +    homepage = "https://mikrotik.com";
> +    downloadPage = "https://mikrotik.com/download";
> +    changelog = "https://wiki.mikrotik.com/wiki/Winbox_changelog";

I doubt it will ever be correct. The changelog isn't even correct anymore for the v3 and should be changed there as well.

https://wiki.mikrotik.com says:

> Our new documentation site can be found here: [help.mikrotik.com/docs/](https://help.mikrotik.com/docs/) wiki.mikrotik.com is no longer being updated.

But i don't think there is a changelog on help.mikrotik.com so we'll have to live with the "application/octet-stream" Content-Type of either 

```
https://download.mikrotik.com/routeros/winbox/${version}/CHANGELOG
```

or

```
https://upgrade.mikrotik.com/routeros/winbox/${version}/CHANGELOG
```



https://github.com/NixOS/nixpkgs/pull/329618/files/3b1674a4110a04b1f063eeede82a0f393a28660d#r1689714775
