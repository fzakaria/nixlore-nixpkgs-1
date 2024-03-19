From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: Refine howto for adding a new maintainer
Date: Tue, 19 Mar 2024 23:33:12 +0000
Message-ID: <285253.rc1531255387@nixpkgs.nixlore.dev>
In-Reply-To: <285253.rc1531223157@nixpkgs.nixlore.dev>
References: <285253@nixpkgs.nixlore.dev> <285253.rc1531223157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285253#discussion_r1531255387
X-GitHub-Login: Atemu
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

The URL conveys the same information (plus anchor) while also providing a handy link if you're not currently sitting inside an editor.
