From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] albyhub: init at 1.17.1
Date: Wed, 12 Mar 2025 15:52:08 +0000
Message-ID: <368929.rc1991804364@nixpkgs.nixlore.dev>
In-Reply-To: <368929.patch.08d3f6944a3c@nixpkgs.nixlore.dev>
References: <368929@nixpkgs.nixlore.dev> <368929.patch.08d3f6944a3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368929#discussion_r1991804364
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/albyhub/ldk-node/default.nix b/pkgs/by-name/al/albyhub/ldk-node/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "ldk-node";
> +  version = "5103098fe571742e90287a3ed1fd51b241aa10d6";
> +
> +  src = fetchFromGitHub {
> +    owner = "getAlby";
> +    repo = pname;

```suggestion
    repo = "ldk-node";
```
#277994
