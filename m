From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dsda-doom: init at 0.27.5
Date: Tue, 19 Dec 2023 00:30:56 +0000
Message-ID: <275291.rc1430780559@nixpkgs.nixlore.dev>
In-Reply-To: <275291.r1787912396@nixpkgs.nixlore.dev>
References: <275291@nixpkgs.nixlore.dev> <275291.r1787912396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275291#discussion_r1430780559
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/doom-ports/dsda-doom/default.nix b/pkgs/games/doom-ports/dsda-doom/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  pname = "dsda-doom";
> +  version = "0.27.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "kraflab";
> +    repo = "dsda-doom";
> +    rev = "v${version}";
> +    sha256 = "sha256-+rvRj6RbJ/RaKmlDZdB2oBm/U6SuHNxye8TdpEOZwQw=";

```suggestion
    hash = "sha256-+rvRj6RbJ/RaKmlDZdB2oBm/U6SuHNxye8TdpEOZwQw=";
```
