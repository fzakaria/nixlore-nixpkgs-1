From: "mfrw" <mfrw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] sourcehut: update all components
Date: Wed, 07 Feb 2024 13:27:01 +0000
Message-ID: <286993.rc1481474058@nixpkgs.nixlore.dev>
In-Reply-To: <286993.patch.62854c0103b3@nixpkgs.nixlore.dev>
References: <286993@nixpkgs.nixlore.dev> <286993.patch.62854c0103b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286993#discussion_r1481474058
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/sourcehut/hub.nix b/pkgs/applications/version-management/sourcehut/hub.nix
> @@ -11,30 +11,34 @@
> [...]
> +  gqlgen = import ./fix-gqlgen-trimpath.nix { inherit unzip; gqlgenVersion = "0.17.41"; };
>  
>    src = fetchFromSourcehut {
>      owner = "~sircmpwn";
>      repo = "hub.sr.ht";
>      rev = version;
> -    sha256 = "sha256-A+lvRsPz5EBnM0gB4PJuxSMpELZTrK14ORxDbTKPXWg=";
> +    sha256 = "sha256-GbBxK3XE+Y6Jiap0Nxa8vk4Kv6IbcdSi4NN59AeKwjA=";

```suggestion
    hash = "sha256-GbBxK3XE+Y6Jiap0Nxa8vk4Kv6IbcdSi4NN59AeKwjA=";
```
