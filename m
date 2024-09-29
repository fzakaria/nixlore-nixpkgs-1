From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stract: init at version 0-unstable-2024-09-14
Date: Sun, 29 Sep 2024 23:09:19 +0000
Message-ID: <343811.rc1780199608@nixpkgs.nixlore.dev>
In-Reply-To: <343811.patch.8a359b2b27f0@nixpkgs.nixlore.dev>
References: <343811@nixpkgs.nixlore.dev> <343811.patch.8a359b2b27f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343811#discussion_r1780199608
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stract/package.nix b/pkgs/by-name/st/stract/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  ];
> +
> +  doCheck = false;
> +  meta = {
> +    description = "Stract is an open source web search engine hosted at stract.com targeted towards tinkerers and developers.";
> +    homepage = "https://github.com/StractOrg/stract";
> +    license = lib.licenses.agpl3Only;
> +    maintainers = [ "ailsa-sun" ];

```suggestion
    maintainers = with lib.maintainers; [ ailsa-sun ];
```
Maintainers should be added as attributes to `maintainers/maintainer-list.nix`. See the [relevant documentation](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md).
