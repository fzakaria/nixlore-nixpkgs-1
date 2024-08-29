From: "luftmensch-luftmensch" <luftmensch-luftmensch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mpvScripts.mpv-notify-send: 0-unstable-2020-02-24 -> 0-unstable-2024-07-11, modernise
Date: Thu, 29 Aug 2024 13:26:18 +0000
Message-ID: <338180.rc1736208584@nixpkgs.nixlore.dev>
In-Reply-To: <338180.patch.e9f0695f3c6f@nixpkgs.nixlore.dev>
References: <338180@nixpkgs.nixlore.dev> <338180.patch.e9f0695f3c6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338180#discussion_r1736208584
X-GitHub-Login: luftmensch-luftmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/mpv-notify-send.nix b/pkgs/applications/video/mpv/scripts/mpv-notify-send.nix
> @@ -13,9 +13,9 @@ buildLua rec {
> [...]
> -    repo = pname;
> +    repo = "mpv-notify-send";
>      rev = "a2bab8b2fd8e8d14faa875b5cc3a73f1276cd88a";
> -    sha256 = "sha256-EwVkhyB87TJ3i9xJmmZMSTMUKvfbImI1S+y1vgRWbDk=";
> +    hash = "sha256-EwVkhyB87TJ3i9xJmmZMSTMUKvfbImI1S+y1vgRWbDk=";
>    };
>  
>    patches = [

We could also ditch the patch since it has been [merged](https://github.com/Parranoh/mpv-notify-send/commit/d98d9fe566b222c5b909e3905e9e201eaec34959)
