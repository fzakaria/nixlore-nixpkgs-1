From: "Ligthiago" <Ligthiago@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] sesh: init at 0.12.0
Date: Sat, 10 Feb 2024 19:32:25 +0000
Message-ID: <287838.rc1485222957@nixpkgs.nixlore.dev>
In-Reply-To: <287838.patch.ba695f9ebfd5@nixpkgs.nixlore.dev>
References: <287838@nixpkgs.nixlore.dev> <287838.patch.ba695f9ebfd5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287838#discussion_r1485222957
X-GitHub-Login: Ligthiago
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/sesh/package.nix b/pkgs/by-name/se/sesh/package.nix
> @@ -0,0 +1,23 @@
> [...]
> +  pname = "sesh";
> +  version = "be2badd29206f66803b76b62b23f6f5e05befe08";
> +
> +  src = fetchFromGitHub {
> +    owner = "joshmedeski";
> +    repo = "sesh";
> +    rev = "be2badd29206f66803b76b62b23f6f5e05befe08";
> +    sha256 = "sha256-8gn4YdKHurPbPuJ+AeCB7x9IDxTtHGpYUZCKlSdujcs=";

```suggestion
    rev = "v${version}";
    sha256 = "sha256-m/EcWh4wfna9PB/NN+MCRUsz5Er0OZ70AAumlKdrm/s=";
```
