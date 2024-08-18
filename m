From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/lubelogger: init
Date: Sun, 18 Aug 2024 18:28:41 +0000
Message-ID: <335653.rc1721034761@nixpkgs.nixlore.dev>
In-Reply-To: <335653.patch.5f9eecfee34f@nixpkgs.nixlore.dev>
References: <335653@nixpkgs.nixlore.dev> <335653.patch.5f9eecfee34f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335653#discussion_r1721034761
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lubelogger/package.nix b/pkgs/by-name/lu/lubelogger/package.nix
> @@ -37,7 +37,6 @@ buildDotnetModule rec {
>      homepage = "https://lubelogger.com";
>      changelog = "https://github.com/hargata/lubelog/releases/tag/v${version}";
>      license = licenses.mit;
> -    maintainers = with maintainers; [ samasaur ];

```suggestion
    maintainers = [ ];
```
and this should probably be a separate PR from the new module
