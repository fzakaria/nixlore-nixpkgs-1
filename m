From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atlassian-plugin-sdk: init at 9.1.1
Date: Wed, 02 Oct 2024 13:29:26 +0000
Message-ID: <345085.rc1784533364@nixpkgs.nixlore.dev>
In-Reply-To: <345085.patch.1c3477b1dce0@nixpkgs.nixlore.dev>
References: <345085@nixpkgs.nixlore.dev> <345085.patch.1c3477b1dce0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345085#discussion_r1784533364
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atlassian-plugin-sdk/package.nix b/pkgs/by-name/at/atlassian-plugin-sdk/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +
> +in
> +stdenv.mkDerivation rec {
> +  pname = "atlassian-plugin-sdk";
> +  version = "9.1.1";
> +
> +  src = fetchurl {
> +    url = "${mavenGroupIdUrl}/${pname}/${version}/${pname}-${version}.tar.gz";

```suggestion
    url = "${mavenGroupIdUrl}/atlassian-plugin-sdk/${version}/atlassian-plugin-sdk-${version}.tar.gz";
```
