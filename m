From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: Refine howto for adding a new maintainer
Date: Tue, 19 Mar 2024 22:55:29 +0000
Message-ID: <285253.rc1531223157@nixpkgs.nixlore.dev>
In-Reply-To: <285253.patch.1273d4830e36@nixpkgs.nixlore.dev>
References: <285253@nixpkgs.nixlore.dev> <285253.patch.1273d4830e36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285253#discussion_r1531223157
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -58,6 +58,10 @@
>           nix-build lib/tests/maintainers.nix
>  
>      See `./scripts/check-maintainer-github-handles.sh` for an example on how to work with this data.
> +
> +    When creating a commit:
> +      * When adding a new maintainer, be aware of the current commit conventions:
> +        https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions.

```suggestion

    When adding a new maintainer, be aware of the current commit conventions documented at CONTRIBUTING.md in the root of Nixpkgs repo.
```

Opening a web browser in order to read a local file is somewhat convoluted.
