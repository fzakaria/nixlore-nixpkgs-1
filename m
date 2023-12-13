From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] Update tmuxPlugins, en masse.
Date: Wed, 13 Dec 2023 09:22:47 +0000
Message-ID: <272954.rc1425072780@nixpkgs.nixlore.dev>
In-Reply-To: <272954.patch.a69f39e6fb71@nixpkgs.nixlore.dev>
References: <272954@nixpkgs.nixlore.dev> <272954.patch.a69f39e6fb71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272954#discussion_r1425072780
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -547,23 +545,23 @@ in rec {
>  
>    sessionist = mkTmuxPlugin {
>      pluginName = "sessionist";
> -    version = "unstable-2017-12-03";
> +    version = "unstable-2023-05-02";

https://github.com/tmux-plugins/tmux-sessionist/tags

```suggestion
    version = "2.3.0-unstable-2023-05-02";
```
