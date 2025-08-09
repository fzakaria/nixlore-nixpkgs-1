From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python313Packages.totalsegmentator: init at 2.5.0
Date: Sat, 09 Aug 2025 09:00:54 +0000
Message-ID: <409156.rc2264614117@nixpkgs.nixlore.dev>
In-Reply-To: <409156.patch.57b3c3932b01@nixpkgs.nixlore.dev>
References: <409156@nixpkgs.nixlore.dev> <409156.patch.57b3c3932b01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409156#discussion_r2264614117
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/batchgeneratorsv2/default.nix b/pkgs/development/python-modules/batchgeneratorsv2/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [
> +    "batchgeneratorsv2"
> +  ];
> +
> +  meta = {
> +    description = "";

```suggestion
    description = "";
```
please add description
