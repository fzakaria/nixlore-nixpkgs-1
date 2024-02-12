From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add NIS One-Click-Backup
Date: Mon, 12 Feb 2024 09:29:38 +0000
Message-ID: <287497.rc1485917769@nixpkgs.nixlore.dev>
In-Reply-To: <287497.patch.92bcc84087d3@nixpkgs.nixlore.dev>
References: <287497@nixpkgs.nixlore.dev> <287497.patch.92bcc84087d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287497#discussion_r1485917769
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -13717,6 +13717,11 @@
>      githubId = 3159451;
>      name = "Nicolas Schneider";
>    };
> +  NIS = {
> +    name = "NSC IT Solutions";
> +    github = "dev-nis";
> +    githubId = "132921300";

```
error: A definition for option `lib.maintainers.NIS.githubId' is not of type `null or (unsigned integer, meaning >=0)'.
```

```suggestion
    githubId = 132921300;
```
