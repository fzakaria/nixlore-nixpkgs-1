From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Littlenavmap
Date: Thu, 25 Apr 2024 09:26:11 +0000
Message-ID: <303912.rc1579166435@nixpkgs.nixlore.dev>
In-Reply-To: <303912.patch.cc20f5549c89@nixpkgs.nixlore.dev>
References: <303912@nixpkgs.nixlore.dev> <303912.patch.cc20f5549c89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303912#discussion_r1579166435
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atools/package.nix b/pkgs/by-name/at/atools/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  pname = "atools";
> +  version = "4.0.6";
> +
> +  src = fetchFromGitHub {
> +    owner = "albar965";
> +    repo = "atools";
> +    rev = "v${version}";
> +    sha256 = "sha256-ieL7cGqXNmGMyTf8tXCSmwQFwyHyy8NwGJ+3Zg92nmM=";

```suggestion
    hash = "sha256-ieL7cGqXNmGMyTf8tXCSmwQFwyHyy8NwGJ+3Zg92nmM=";
```

https://nixos.org/manual/nixpkgs/unstable/#fetchfromgithub
