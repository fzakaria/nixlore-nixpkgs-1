From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-hass-agent: init at 11.1.2
Date: Sun, 02 Feb 2025 19:33:17 +0000
Message-ID: <374215.rc1938561523@nixpkgs.nixlore.dev>
In-Reply-To: <374215.patch.3fae2f4a2797@nixpkgs.nixlore.dev>
References: <374215@nixpkgs.nixlore.dev> <374215.patch.3fae2f4a2797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374215#discussion_r1938561523
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/go-hass-agent/package.nix b/pkgs/by-name/go/go-hass-agent/package.nix
> @@ -0,0 +1,115 @@
> [...]
> +buildGoModule rec {
> +  pname = "go-hass-agent";
> +  version = "11.1.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "joshuar";
> +    repo = pname;
> +    tag = "v11.1.2";

```suggestion
    repo = "go-hass-agent";
    tag = "v${version}";
```
