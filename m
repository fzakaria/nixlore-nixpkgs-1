From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prayer: remove
Date: Fri, 10 Nov 2023 19:25:03 +0000
Message-ID: <266532.rc1389823695@nixpkgs.nixlore.dev>
In-Reply-To: <266532.patch.65f8f0784d6a@nixpkgs.nixlore.dev>
References: <266532@nixpkgs.nixlore.dev> <266532.patch.65f8f0784d6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266532#discussion_r1389823695
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -86,7 +86,6 @@ in
>        #rtkit = 45; # dynamically allocated 2021-09-03
>        dovecot2 = 46;
>        dovenull2 = 47;
> -      prayer = 49;
>        mpd = 50;

```suggestion
      # prayer = 49 # dropped in 23.11
      mpd = 50;
```
