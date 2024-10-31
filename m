From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mopidy-argos: init at version 1.15.0
Date: Thu, 31 Oct 2024 13:37:47 +0000
Message-ID: <273471.rc1824476622@nixpkgs.nixlore.dev>
In-Reply-To: <273471.patch.84500a07429c@nixpkgs.nixlore.dev>
References: <273471@nixpkgs.nixlore.dev> <273471.patch.84500a07429c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273471#discussion_r1824476622
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mopidy/argos.nix b/pkgs/applications/audio/mopidy/argos.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "orontee";
> +    repo = "argos";
> +    rev = "refs/tags/v${version}";
> +    sha256 = "UOKzbC3/4YQTiXdVdGJCYjdVPHzK8vYo4IIb0ZKASac=";
> +  };
> +  format = "pyproject";

```suggestion
  pyproject = true;
```
