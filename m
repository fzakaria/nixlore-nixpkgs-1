From: "champloo" <champloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add Hyper-V fixes, and Enhanced Guest support option
Date: Sun, 18 Aug 2024 14:16:19 +0000
Message-ID: <300418.rc1720987223@nixpkgs.nixlore.dev>
In-Reply-To: <300418.patch.213121951d85@nixpkgs.nixlore.dev>
References: <300418@nixpkgs.nixlore.dev> <300418.patch.213121951d85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300418#discussion_r1720987223
X-GitHub-Login: champloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/hyperv-guest.nix b/nixos/modules/virtualisation/hyperv-guest.nix
> @@ -10,6 +10,9 @@ in {
>      virtualisation.hypervGuest = {
>        enable = mkEnableOption (lib.mdDoc "Hyper-V Guest Support");
>  
> +      enhancedSession =

```suggestion
      enhancedSession.enable =
```
Should add `.enable` to make @MatthewCash's [suggested change](https://github.com/NixOS/nixpkgs/pull/300418/files#r1643678489) work or remove `.enable` from both
