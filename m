From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] librenms-agent: init, nixos/librenms-agent: init
Date: Sun, 03 Dec 2023 22:29:53 +0000
Message-ID: <271427.rc1413220567@nixpkgs.nixlore.dev>
In-Reply-To: <271427.patch.5905b7b40d2d@nixpkgs.nixlore.dev>
References: <271427@nixpkgs.nixlore.dev> <271427.patch.5905b7b40d2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271427#discussion_r1413220567
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/librenms-agent/package.nix b/pkgs/by-name/li/librenms-agent/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  version = "1.2.6b5";
> +
> +  src = fetchFromGitHub {
> +    owner = "librenms";
> +    repo = "librenms-agent";
> +    # upstream provides no git tags
> +    rev = "f6d6ff5b88bd47e738754fe72c4a4e5eb4e78d08";
> +    sha256 = "sha256-b62xkwJ09BQe/XRXZqnOr5JUpLjLIqYRETr/wTim/h4=";

```suggestion
    hash = "sha256-b62xkwJ09BQe/XRXZqnOr5JUpLjLIqYRETr/wTim/h4=";
```
