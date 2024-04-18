From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] snapcraft: init at 8.2.0
Date: Thu, 18 Apr 2024 11:49:28 +0000
Message-ID: <305035.rc1570569162@nixpkgs.nixlore.dev>
In-Reply-To: <305035.patch.ac694ae62879@nixpkgs.nixlore.dev>
References: <305035@nixpkgs.nixlore.dev> <305035.patch.ac694ae62879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305035#discussion_r1570569162
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-apt/default.nix b/pkgs/development/python-modules/python-apt/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  version = "2.7.6";
> +
> +  pyproject = true;
> +
> +  src = fetchgit {
> +    url = "https://git.launchpad.net/python-apt";
> +    rev = "refs/tags/${version}";
> +    sha256 = "sha256-1jTe8ncMKV78+cfSZ6p6qdjxs0plZLB4VwVtPLtDlAc=";

```suggestion
    hash = "sha256-1jTe8ncMKV78+cfSZ6p6qdjxs0plZLB4VwVtPLtDlAc=";
```
