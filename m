From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] librenms-agent: init, nixos/librenms-agent: init
Date: Sun, 03 Dec 2023 13:14:46 +0000
Message-ID: <271427.rc1413077423@nixpkgs.nixlore.dev>
In-Reply-To: <271427.r1761211230@nixpkgs.nixlore.dev>
References: <271427@nixpkgs.nixlore.dev> <271427.r1761211230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271427#discussion_r1413077423
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/librenms-agent/default.nix b/pkgs/servers/monitoring/librenms-agent/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +stdenv.mkDerivation rec {
> +
> +  pname = "librenms-agent";
> +  version = "1.2.6b5";
> +
> +  src = fetchFromGitHub {
> +    owner = "librenms";
> +    repo = pname;

```suggestion
    repo = "librenms-agent";
```
