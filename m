From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonPackages: Add OpenStack Octavia client and Neutron bindings
Date: Thu, 01 Aug 2024 19:05:05 +0000
Message-ID: <322593.rc1700689036@nixpkgs.nixlore.dev>
In-Reply-To: <322593.patch.03b19fdb87ea@nixpkgs.nixlore.dev>
References: <322593@nixpkgs.nixlore.dev> <322593.patch.03b19fdb87ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322593#discussion_r1700689036
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-neutronclient/default.nix b/pkgs/development/python-modules/python-neutronclient/default.nix
> @@ -0,0 +1,98 @@
> [...]
> +  ];
> +
> +  nativeCheckInputs = [
> +    hacking
> +    fixtures
> +    oslotest
> +    osprofiler
> +    openstackclient

```suggestion
    python-openstackclient
```

Should be the library python-openstackclient
