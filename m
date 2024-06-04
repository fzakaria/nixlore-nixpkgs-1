From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] catppuccin-whiskers: init at 2.4.0
Date: Tue, 04 Jun 2024 19:49:51 +0000
Message-ID: <317021.rc1626529572@nixpkgs.nixlore.dev>
In-Reply-To: <317021.patch.47df37bb0e8e@nixpkgs.nixlore.dev>
References: <317021@nixpkgs.nixlore.dev> <317021.patch.47df37bb0e8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317021#discussion_r1626529572
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -14335,6 +14335,11 @@
>      githubId = 1009523;
>      name = "Ashijit Pramanik";
>    };
> +  Name = {

```suggestion
  Name = {
    name = "Name";
```
