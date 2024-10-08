From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mastodon: 4.2.13 -> 4.3.0
Date: Tue, 08 Oct 2024 23:02:49 +0000
Message-ID: <337545.rc1792600067@nixpkgs.nixlore.dev>
In-Reply-To: <337545.patch.36a83a3bf1d5@nixpkgs.nixlore.dev>
References: <337545@nixpkgs.nixlore.dev> <337545.patch.36a83a3bf1d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337545#discussion_r1792600067
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mastodon/yarn.nix b/pkgs/servers/mastodon/yarn.nix
> @@ -0,0 +1,34 @@
> [...]
> +  src,
> +  hash,
> +}:
> +stdenvNoCC.mkDerivation {
> +  name = "yarn-deps";
> +  nativeBuildInputs = [
> +    yarn-berry
> +    cacert

```suggestion
```
if we only use NODE_EXTRA_CA_CERTS below, this does nothing
