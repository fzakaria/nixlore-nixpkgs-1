From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers/teams: vim -> neovim
Date: Sun, 22 Dec 2024 21:41:14 +0000
Message-ID: <367471.rc1895066710@nixpkgs.nixlore.dev>
In-Reply-To: <367471.patch.0800968c8006@nixpkgs.nixlore.dev>
References: <367471@nixpkgs.nixlore.dev> <367471.patch.0800968c8006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367471#discussion_r1895066710
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
> @@ -1091,9 +1091,10 @@ with lib.maintainers;
>  
>    vim = {

We probably should keep it in sync with GitHub team name

```suggestion
  neovim = {
```
