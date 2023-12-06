From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] maintainers-list.nix: Document (current) invitation process, add get-maintainer.sh
Date: Wed, 06 Dec 2023 22:27:52 +0000
Message-ID: <267084.rc1418049827@nixpkgs.nixlore.dev>
In-Reply-To: <267084.patch.b6010ec4f737@nixpkgs.nixlore.dev>
References: <267084@nixpkgs.nixlore.dev> <267084.patch.b6010ec4f737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267084#discussion_r1418049827
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/README.md b/maintainers/scripts/README.md
> @@ -0,0 +1,22 @@
> +# Maintainer scripts
> +
> +This folder contains various executable scripts for nixpkgs maintainers,
> +and supporting data or nixlang files as needed.

```suggestion
This folder contains various executable scripts for nixpkgs maintainers,
and supporting data or nixlang files as needed.
These scripts generally aren't a stable interface and may changed or be removed.
```

I think generally files in the source shouldn't be relied upon, so just emphasising this here.
