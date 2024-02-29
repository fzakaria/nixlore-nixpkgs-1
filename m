From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] roon-tui: init at 0.3.0
Date: Thu, 29 Feb 2024 00:57:13 +0000
Message-ID: <291476.rc1506853016@nixpkgs.nixlore.dev>
In-Reply-To: <291476.patch.fdd3d04748dd@nixpkgs.nixlore.dev>
References: <291476@nixpkgs.nixlore.dev> <291476.patch.fdd3d04748dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291476#discussion_r1506853016
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/roon-tui/package.nix b/pkgs/by-name/ro/roon-tui/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +}:
> +rustPlatform.buildRustPackage rec {
> +  pname = "roon-tui";
> +  version = "0.3.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "TheAppgineer";
> +    repo = pname;

```suggestion
    repo = "roon-tui";
```

https://github.com/NixOS/nixpkgs/issues/277994
