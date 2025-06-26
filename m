From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kardolus-chatgpt-cli: init at 1.8.4
Date: Thu, 26 Jun 2025 16:10:55 +0000
Message-ID: <418977.rc2169421596@nixpkgs.nixlore.dev>
In-Reply-To: <418977.patch.31f49c2d6f30@nixpkgs.nixlore.dev>
References: <418977@nixpkgs.nixlore.dev> <418977.patch.31f49c2d6f30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418977#discussion_r2169421596
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -20833,13 +20833,18 @@
> [...]
>    ramblurr = {
>      name = "Casey Link";
>      email = "nix@caseylink.com";
>      github = "Ramblurr";
>      githubId = 14830;
>      keys = [ { fingerprint = "978C 4D08 058B A26E B97C  B518 2078 2DBC ACFA ACDA"; } ];
> -  };
> + };

```suggestion
  };
```
Should not've done that. Run `nix fmt` or `nix-shell --run treefmt` and squash the fix to the `maintainers: ...` commit
