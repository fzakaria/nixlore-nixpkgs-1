From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filebeat8: init at 8.16.1
Date: Fri, 03 Jan 2025 09:46:15 +0000
Message-ID: <364263.rc1901619616@nixpkgs.nixlore.dev>
In-Reply-To: <364263.patch.dc72483b0aa3@nixpkgs.nixlore.dev>
References: <364263@nixpkgs.nixlore.dev> <364263.patch.dc72483b0aa3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364263#discussion_r1901619616
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/filebeat8/package.nix b/pkgs/by-name/fi/filebeat8/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  pname = "filebeat";
> +  version = "8.16.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "elastic";
> +    repo = "beats";
> +    tag = "v${version}";
> +    sha256 = "sha256-suzubh5aILiuRe8/wb52fnSujGNhGRXBxE8jv1WDzNc=";

```suggestion
    hash = "sha256-suzubh5aILiuRe8/wb52fnSujGNhGRXBxE8jv1WDzNc=";
```
