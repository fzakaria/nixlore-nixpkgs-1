From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] albyhub: init at 1.17.1
Date: Mon, 02 Jun 2025 17:32:57 +0000
Message-ID: <368929.rc2121771732@nixpkgs.nixlore.dev>
In-Reply-To: <368929.patch.08d3f6944a3c@nixpkgs.nixlore.dev>
References: <368929@nixpkgs.nixlore.dev> <368929.patch.08d3f6944a3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368929#discussion_r2121771732
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/albyhub/package.nix b/pkgs/by-name/al/albyhub/package.nix
> @@ -0,0 +1,113 @@
> [...]
> +buildGoModule rec {
> +  pname = "albyhub";
> +  version = "v1.17.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "getAlby";
> +    repo = "hub";
> +    rev = "v1.17.1";

```suggestion
    tag = "v{version}";
```
`tag` ensures this doesn't accidentally fetch a branch
