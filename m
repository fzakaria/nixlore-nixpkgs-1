From: "ocfox" <ocfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bellepoule: init at 5.5
Date: Thu, 02 Nov 2023 02:40:44 +0000
Message-ID: <264799.rc1379527826@nixpkgs.nixlore.dev>
In-Reply-To: <264799.r1709359645@nixpkgs.nixlore.dev>
References: <264799@nixpkgs.nixlore.dev> <264799.r1709359645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264799#discussion_r1379527826
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bellepoule/default.nix b/pkgs/applications/misc/bellepoule/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "bellepoule";
> +  version = "5.4";
> +
> +  src = (fetchgit {
> +    url = "https://git.launchpad.net/bellepoule";
> +    rev = "${version}";

```suggestion
    rev = version;
```
