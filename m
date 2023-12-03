From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] librenms-agent: init, nixos/librenms-agent: init
Date: Sun, 03 Dec 2023 20:29:31 +0000
Message-ID: <271427.rc1413201627@nixpkgs.nixlore.dev>
In-Reply-To: <271427.patch.5905b7b40d2d@nixpkgs.nixlore.dev>
References: <271427@nixpkgs.nixlore.dev> <271427.patch.5905b7b40d2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271427#discussion_r1413201627
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/librenms-agent/package.nix b/pkgs/by-name/li/librenms-agent/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +stdenv.mkDerivation {
> +  pname = "librenms-agent";
> +  version = "1.2.6b5";
> +
> +  src = fetchFromGitHub {
> +    owner = "librenms";
> +    repo = "librenms-agent";
> +    # upstream provides no visible releases/tags

```suggestion
    # upstream provides no git tags
```
