From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: Refine howto for adding a new maintainer
Date: Wed, 31 Jan 2024 11:31:09 +0000
Message-ID: <285253.rc1472692741@nixpkgs.nixlore.dev>
In-Reply-To: <285253.patch.1273d4830e36@nixpkgs.nixlore.dev>
References: <285253@nixpkgs.nixlore.dev> <285253.patch.1273d4830e36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285253#discussion_r1472692741
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -58,6 +58,9 @@
>           nix-build lib/tests/maintainers.nix
>  
>      See `./scripts/check-maintainer-github-handles.sh` for an example on how to work with this data.
> +
> +    When creating a commit:
> +      * When you add a maintainer: Use `maintainers: handle` as commit message.

```suggestion
      * When you add yourself as a maintainer, please be aware of the commit message conventions: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions
```
