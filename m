From: "Rucadi" <Rucadi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] compiler-explorer: init at 10723
Date: Fri, 01 Mar 2024 15:33:44 +0000
Message-ID: <290706.rc1509165907@nixpkgs.nixlore.dev>
In-Reply-To: <290706.rc1508890648@nixpkgs.nixlore.dev>
References: <290706@nixpkgs.nixlore.dev> <290706.rc1508890648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290706#discussion_r1509165907
X-GitHub-Login: Rucadi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/compiler-explorer/package.nix b/pkgs/by-name/co/compiler-explorer/package.nix
> @@ -0,0 +1,144 @@
> [...]
> +     cd $out
> +     cp ${ceConfigFile} etc/config/compiler-explorer.defaults.properties
> +     cp ${executionConfigFile} etc/config/execution.defaults.properties
> +     cp ${cConfigFile} etc/config/c.defaults.properties
> +     cp ${cppConfigFile} etc/config/c++.defaults.properties
> +     cp ${rustConfigFile} etc/config/rust.defaults.properties
> +     cp ${pythonConfigFile} etc/config/python.defaults.properties
> +     cp ${goConfigFile} etc/config/go.defaults.properties

[loadSiteTemplates(configDir);](https://github.com/compiler-explorer/compiler-explorer/blob/1e72627cb7b9c61860f0588069cb0dd3ed2807d1/app.ts#L665-L666)

It seems like it could be done without much hassle
