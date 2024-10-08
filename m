From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tclPackages: init
Date: Tue, 08 Oct 2024 14:44:23 +0000
Message-ID: <344716.rc1792021046@nixpkgs.nixlore.dev>
In-Reply-To: <344716.patch.8ae3e7f404e0@nixpkgs.nixlore.dev>
References: <344716@nixpkgs.nixlore.dev> <344716.patch.8ae3e7f404e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344716#discussion_r1792021046
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/tcl.section.md b/doc/languages-frameworks/tcl.section.md
> @@ -0,0 +1,54 @@
> [...]
> +
> +mkTclDerivation rec {
> +  pname = "tcltls";
> +  version = "1.7.22";
> +
> +  src = fetchzip {
> +    url = "https://core.tcl-lang.org/tcltls/uv/tcltls-${version}.tar.gz";
> +    sha256 = "sha256-TOouWcQc3MNyJtaAGUGbaQoaCWVe6g3BPERct/V65vk=";

```suggestion
    hash = "sha256-TOouWcQc3MNyJtaAGUGbaQoaCWVe6g3BPERct/V65vk=";
```
