From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vidmerger: init at 0.3.2
Date: Thu, 21 Mar 2024 11:54:14 +0000
Message-ID: <297266.rc1533751094@nixpkgs.nixlore.dev>
In-Reply-To: <297266.patch.89ea04dc7091@nixpkgs.nixlore.dev>
References: <297266@nixpkgs.nixlore.dev> <297266.patch.89ea04dc7091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297266#discussion_r1533751094
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -1,1284 +1,1293 @@
> [...]
> +    cecill-c = {
> +      spdxId = "CECILL-C";
> +      fullName = "CeCILL-C Free Software License Agreement";
> +    };
> +    commons-clause = {
> +      fullName = "Commons Clause License";
> +      free = false;
> +    };

```suggestion

    commons-clause = {
      fullName = "Commons Clause License";
      url = "https://commonsclause.com/";
      free = false;
    };

```

and please only change the newly-added lines; the rest of the file doesn't need to be changed.
