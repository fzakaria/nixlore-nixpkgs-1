From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protonmail-desktop: init at 1.0.1
Date: Mon, 18 Mar 2024 15:33:36 +0000
Message-ID: <296127.rc1528789177@nixpkgs.nixlore.dev>
In-Reply-To: <296127.r1943438782@nixpkgs.nixlore.dev>
References: <296127@nixpkgs.nixlore.dev> <296127.r1943438782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296127#discussion_r1528789177
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-mail/package.nix b/pkgs/by-name/pr/proton-mail/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "proton-mail";
> +  versionBase = "1.0.0";
> +  versionSuffix = "beta";
> +  version = "${versionBase}-${versionSuffix}";
> +
> +  src = fetchurl {
> +    url = "https://github.com/ProtonMail/inbox-desktop/releases/download/v${versionBase}/${pname}_${versionBase}_amd64.deb";

```suggestion
    url = "https://github.com/ProtonMail/inbox-desktop/releases/download/v${versionBase}/protpn-mail_${versionBase}_amd64.deb";
```
See #277994. Also applies to other occurrences.
