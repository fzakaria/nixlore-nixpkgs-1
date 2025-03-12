From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zizmor: 1.4.1 -> 1.5.1
Date: Wed, 12 Mar 2025 16:03:34 +0000
Message-ID: <389266.rc1991826818@nixpkgs.nixlore.dev>
In-Reply-To: <389266.patch.ff7761f344a1@nixpkgs.nixlore.dev>
References: <389266@nixpkgs.nixlore.dev> <389266.patch.ff7761f344a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389266#discussion_r1991826818
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zi/zizmor/package.nix b/pkgs/by-name/zi/zizmor/package.nix
> @@ -1,29 +1,32 @@
> [...]
>  
>    useFetchCargoVendor = true;
> -  cargoHash = "sha256-XXV3aOIbzIZ8B7UlkhSeiHoa9H9GJiF8ZMzLS0e0R0w=";
> +  cargoHash = "sha256-CRjr4X525t7xaFsnX3gOy4+HJis5T8nw6zrhkW60Bpw=";
>  
>    passthru.tests.version = testers.testVersion {
>      package = zizmor;
>    };

Lets change this to `versionCheckHook` while we're at it
